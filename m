From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.libnvshmem: add GaetanLepage to maintainers
Date: Thu, 26 Mar 2026 21:11:46 +0000
Message-ID: <503855.patch.02e32e37db85@nixpkgs.nixlore.dev>
In-Reply-To: <503855@nixpkgs.nixlore.dev>
References: <503855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503855/commits/02e32e37db8585cbc70020c83872e77fcb2a0d21
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index f8a0dddad6a8..d1960e913be2 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -192,7 +192,10 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    maintainers = [ maintainers.connorbaker ];
+    maintainers = with maintainers; [
+      connorbaker
+      GaetanLepage
+    ];
     teams = [ teams.cuda ];
   };
 })
