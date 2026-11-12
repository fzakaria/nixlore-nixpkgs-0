From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gd: enable structuredAttrs
Date: Thu, 12 Nov 2026 17:54:48 +0000
Message-ID: <587283.patch.f98f0f7335e4@nixpkgs.nixlore.dev>
In-Reply-To: <587283@nixpkgs.nixlore.dev>
References: <587283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587283/commits/f98f0f7335e412c2c02063ae1e0f362ddabd958e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index d12132b2ee33..a8e835c0b12a 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails 2 tests
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://libgd.github.io/";
     description = "Dynamic image creation library";
