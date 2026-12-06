From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yggdrasil-jumper: 0.4.2 -> 0.4.3
Date: Sun, 06 Dec 2026 15:29:43 +0000
Message-ID: <598348.patch.5492422c2f50@nixpkgs.nixlore.dev>
In-Reply-To: <598348@nixpkgs.nixlore.dev>
References: <598348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598348/commits/5492422c2f50d742065d2697145d02725aac120c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3af713e8206e9664d2b9bd9e58d4b7afaa3565c)
---
 pkgs/by-name/yg/yggdrasil-jumper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/yggdrasil-jumper/package.nix b/pkgs/by-name/yg/yggdrasil-jumper/package.nix
index d03f80b28756..14d2852b9226 100644
--- a/pkgs/by-name/yg/yggdrasil-jumper/package.nix
+++ b/pkgs/by-name/yg/yggdrasil-jumper/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yggdrasil-jumper";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "one-d-wide";
     repo = "yggdrasil-jumper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dElC+q76dE3SlVY4+aauNmeqcNdfj0mMjg51WRuywJI=";
+    hash = "sha256-5Cy/q4pvu6VZcsL9MramLVtaPJN/Fvk21Z8awoWr0i4=";
   };
 
-  cargoHash = "sha256-hCKw+kmcnNF8U3KyBjPjBeeA8abZf/oYtimtUFo7t7w=";
+  cargoHash = "sha256-M8T7pGA/PZtOJymw2VrgCWcV3njuljpBi1K1yTatLnM=";
 
   passthru.updateScript = nix-update-script { };
 
