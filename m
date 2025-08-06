From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-container-toolkit: add meta.mainProgram
Date: Wed, 06 Aug 2025 00:43:34 +0000
Message-ID: <431310.patch.093d9ba28cdc@nixpkgs.nixlore.dev>
In-Reply-To: <431310@nixpkgs.nixlore.dev>
References: <431310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431310/commits/093d9ba28cdcde43d760df1d5e8ea581f5e64a08
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/nv/nvidia-container-toolkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 5be683501799..11bd87d34ed8 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -91,6 +91,7 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://gitlab.com/nvidia/container-toolkit/container-toolkit";
     description = "NVIDIA Container Toolkit";
+    mainProgram = "nvidia-ctk";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
