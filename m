From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidiaCtkPackages.nvidia-container-toolkit-docker: 1.20.1 -> 1.20.2
Date: Tue, 17 Nov 2026 08:26:53 +0000
Message-ID: <589387.patch.2aef6555967b@nixpkgs.nixlore.dev>
In-Reply-To: <589387@nixpkgs.nixlore.dev>
References: <589387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589387/commits/2aef6555967bc402d35f94d5827125dbe5dce582
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 31fd6613b686..c6560dbc7b6a 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -12,7 +12,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nvidia-container-toolkit";
-  version = "1.20.1";
+  version = "1.20.2";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "NVIDIA";
     repo = "nvidia-container-toolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DGu2T9RU4D9y7EfGe/7NxHUzV5b672ql1fdqXf185Dk=";
+    hash = "sha256-/aiDppChkLJwt8uEkpdatCjN30K9uuxFdX5KZMRGO70=";
   };
 
   outputs = [
