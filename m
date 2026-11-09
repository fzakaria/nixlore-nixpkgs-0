From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] cudaPackages.libcuobjclient: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:32 +0000
Message-ID: <585270.patch.0375dfc7317a@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/0375dfc7317adc1ec3349c50cc2c12287593a062
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcuobjclient.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcuobjclient.nix b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
index 660f88df7521..b026bf6f2a0f 100644
--- a/pkgs/development/cuda-modules/packages/libcuobjclient.nix
+++ b/pkgs/development/cuda-modules/packages/libcuobjclient.nix
@@ -31,5 +31,8 @@ buildRedist {
     '';
     homepage = "https://docs.nvidia.com/gpudirect-storage/cuobject/";
     changelog = "https://docs.nvidia.com/gpudirect-storage/cuobject/";
+    pkgConfigModules = [
+      "cuobjclient"
+    ];
   };
 }
