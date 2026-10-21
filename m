From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-nuke: 0.52.0 -> 0.53.0
Date: Wed, 21 Oct 2026 01:00:45 +0000
Message-ID: <576619.patch.4c0315b25885@nixpkgs.nixlore.dev>
In-Reply-To: <576619@nixpkgs.nixlore.dev>
References: <576619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576619/commits/4c0315b258857fc59601baaf1b9676393ce383f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-nuke/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-nuke/package.nix b/pkgs/by-name/cl/cloud-nuke/package.nix
index 17eec3bdfdd0..09af84f0f19f 100644
--- a/pkgs/by-name/cl/cloud-nuke/package.nix
+++ b/pkgs/by-name/cl/cloud-nuke/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cloud-nuke";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "cloud-nuke";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UW6n1TFKkricWX71/zHGwLY+0fLtZRkAUU8bQQc5Lwg=";
+    hash = "sha256-vZPKxpMgUuHGIJPh5CVt/G0gLM6O+hZR/KGiywrKu6E=";
   };
 
-  vendorHash = "sha256-ztaQ4PnBk5lr5PXK6O0MYt+dUNKIxB+/gpGZ4izaqWs=";
+  vendorHash = "sha256-Cc9ubm+hiVMoczdZOQJ3ptR79Wc0UeP+1YHokLvR+Zo=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
