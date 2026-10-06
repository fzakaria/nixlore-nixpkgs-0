From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.libcudss: use meta.cmakeConfigModules
Date: Tue, 06 Oct 2026 05:14:15 +0000
Message-ID: <570754.patch.48008b803879@nixpkgs.nixlore.dev>
In-Reply-To: <570754@nixpkgs.nixlore.dev>
References: <570754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570754/commits/48008b803879d6dbf5ef6182c45b7f7011013686
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcudss.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/packages/libcudss.nix b/pkgs/development/cuda-modules/packages/libcudss.nix
index 6dc547d592bd..0ef206a3ecdc 100644
--- a/pkgs/development/cuda-modules/packages/libcudss.nix
+++ b/pkgs/development/cuda-modules/packages/libcudss.nix
@@ -64,5 +64,6 @@ buildRedist {
     '';
     homepage = "https://developer.nvidia.com/cudss";
     changelog = "https://docs.nvidia.com/cuda/cudss/release_notes.html";
+    cmakeConfigModules = [ "cudss" ];
   };
 }
