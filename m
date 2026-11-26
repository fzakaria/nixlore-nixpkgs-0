From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automatic-timezoned: 2.0.170 -> 2.0.172
Date: Thu, 26 Nov 2026 09:41:33 +0000
Message-ID: <593516.patch.b54808344854@nixpkgs.nixlore.dev>
In-Reply-To: <593516@nixpkgs.nixlore.dev>
References: <593516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593516/commits/b548083448547bb7ac95a935458e0e9bdcc8a954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-timezoned/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/automatic-timezoned/package.nix b/pkgs/by-name/au/automatic-timezoned/package.nix
index e153a26c8c22..de9ecc598b28 100644
--- a/pkgs/by-name/au/automatic-timezoned/package.nix
+++ b/pkgs/by-name/au/automatic-timezoned/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "automatic-timezoned";
-  version = "2.0.170";
+  version = "2.0.172";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "maxbrunet";
     repo = "automatic-timezoned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-84tSJ7xPZcKRvjEGa9qtVqeIjGWZhPRgrj2XxoCicqM=";
+    hash = "sha256-BebeF45VwiYBXkDHbG2ypYLrYLWXsT6PsUIfNyW9tz8=";
   };
 
-  cargoHash = "sha256-bFjxowXRpSueNvz52u37hFz2LmTMkZqpKET2wkavlNA=";
+  cargoHash = "sha256-9ikapptlg+ZuwOHjOaXEsZeqHX8C8onpjIo3Sa+uBIs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
