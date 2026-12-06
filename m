From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] automatic-timezoned: 2.0.172 -> 2.0.177
Date: Sun, 06 Dec 2026 17:29:19 +0000
Message-ID: <598381.patch.c5ddf700cd45@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/c5ddf700cd457cafeeca5a8126f0cc0836dc456e
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-timezoned/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/automatic-timezoned/package.nix b/pkgs/by-name/au/automatic-timezoned/package.nix
index de9ecc598b28..efc1bbeaac04 100644
--- a/pkgs/by-name/au/automatic-timezoned/package.nix
+++ b/pkgs/by-name/au/automatic-timezoned/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "automatic-timezoned";
-  version = "2.0.172";
+  version = "2.0.177";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "maxbrunet";
     repo = "automatic-timezoned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BebeF45VwiYBXkDHbG2ypYLrYLWXsT6PsUIfNyW9tz8=";
+    hash = "sha256-Pyega3GDcI83zZvpMldGhBJAYLSSa/VS+inKF2khQLw=";
   };
 
-  cargoHash = "sha256-9ikapptlg+ZuwOHjOaXEsZeqHX8C8onpjIo3Sa+uBIs=";
+  cargoHash = "sha256-/XsjJfXAZOpLDcJgbkCi7Gw9p+d04/FyzdiMBPQ7b+Q=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
