From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automatic-timezoned: 2.0.164 -> 2.0.170
Date: Sat, 14 Nov 2026 11:42:38 +0000
Message-ID: <588096.patch.f36d8292a3e5@nixpkgs.nixlore.dev>
In-Reply-To: <588096@nixpkgs.nixlore.dev>
References: <588096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588096/commits/f36d8292a3e5731337fe0a6efad13389e3f59475
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-timezoned/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/automatic-timezoned/package.nix b/pkgs/by-name/au/automatic-timezoned/package.nix
index a772d86ca6b4..e153a26c8c22 100644
--- a/pkgs/by-name/au/automatic-timezoned/package.nix
+++ b/pkgs/by-name/au/automatic-timezoned/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "automatic-timezoned";
-  version = "2.0.164";
+  version = "2.0.170";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "maxbrunet";
     repo = "automatic-timezoned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/LD5EaeBzN+GDhx3Anw54GZxgMi5zST1Nl61dVKHGhM=";
+    hash = "sha256-84tSJ7xPZcKRvjEGa9qtVqeIjGWZhPRgrj2XxoCicqM=";
   };
 
-  cargoHash = "sha256-zKWFJCClYZEVAPLeOtLkA5siYCg0ymUp5fEiLRabf/I=";
+  cargoHash = "sha256-bFjxowXRpSueNvz52u37hFz2LmTMkZqpKET2wkavlNA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
