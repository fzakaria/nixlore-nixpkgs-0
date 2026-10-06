From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: fix typo in enableCudaDriverCompat
Date: Tue, 06 Oct 2026 12:44:16 +0000
Message-ID: <570866.patch.fb02e370c342@nixpkgs.nixlore.dev>
In-Reply-To: <570866@nixpkgs.nixlore.dev>
References: <570866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570866/commits/fb02e370c3428cad52720a87e8e95961d193a4a9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index a08f8341cc5b..4ac87eefe5cd 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -354,7 +354,7 @@ let
       description = ''
         Whether to enable the cuda_compat package which provides user mode backports of newer kernel
         mode driver functionality.
-        Ony enable this if your host driver is older than the driver provided by the default
+        Only enable this if your host driver is older than the driver provided by the default
         cudaPackages package set.
       '';
     };
