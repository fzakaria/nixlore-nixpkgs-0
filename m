From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] m17n_lib: enable structuredAttrs
Date: Thu, 26 Nov 2026 20:31:57 +0000
Message-ID: <593824.patch.cbe242da64ef@nixpkgs.nixlore.dev>
In-Reply-To: <593824@nixpkgs.nixlore.dev>
References: <593824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593824/commits/cbe242da64efe6a2ba6c25e7ffdccfcc54bd25a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m17n_lib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/m1/m17n_lib/package.nix b/pkgs/by-name/m1/m17n_lib/package.nix
index 964194228b34..45297c413535 100644
--- a/pkgs/by-name/m1/m17n_lib/package.nix
+++ b/pkgs/by-name/m1/m17n_lib/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.nongnu.org/m17n/";
     description = "Multilingual text processing library (runtime)";
