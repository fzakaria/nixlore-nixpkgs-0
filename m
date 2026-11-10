From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnst: 0.2.0-alpha3 -> 0.3.0-alpha
Date: Tue, 10 Nov 2026 20:27:20 +0000
Message-ID: <586370.patch.07c33ad49223@nixpkgs.nixlore.dev>
In-Reply-To: <586370@nixpkgs.nixlore.dev>
References: <586370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586370/commits/07c33ad492233cb422b0acb74db58c4d9b6a177e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnst/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnst/package.nix b/pkgs/by-name/dn/dnst/package.nix
index 099b7647a114..43f56caeaa3a 100644
--- a/pkgs/by-name/dn/dnst/package.nix
+++ b/pkgs/by-name/dn/dnst/package.nix
@@ -10,14 +10,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnst";
-  version = "0.2.0-alpha3";
+  version = "0.3.0-alpha";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "dnst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Sgj2OZptG/bMsuYdGfaaY62qh4uUyxdbit6vpWWm9w=";
+    hash = "sha256-rXrjHxUJI+D6lLCAVEGr4OGE60eKhxvVe56YV0TFqM8=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-8pzf4GeBJbqIZf6KAqROEAvFAqtf6XLODWhS3RVfpAQ=";
+  cargoHash = "sha256-70F8vajZSLkBS1YWFVSXhPwYGM1WHYUaGps4fhtRYkk=";
 
   postInstall = ''
     mkdir -p $out/libexec
