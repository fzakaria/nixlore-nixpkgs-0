From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] giflib: enable structuredAttrs
Date: Fri, 06 Nov 2026 17:34:51 +0000
Message-ID: <584103.patch.38a609e467cd@nixpkgs.nixlore.dev>
In-Reply-To: <584103@nixpkgs.nixlore.dev>
References: <584103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584103/commits/38a609e467cdc6c038381c40c0d1b50bef13b061
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giflib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index 5695182dd1fa..e2dc0758be2a 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
       ;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for reading and writing gif images";
     homepage = "https://giflib.sourceforge.net/";
