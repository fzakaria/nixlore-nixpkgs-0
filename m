From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.tsme-test: restrict to x86_64-linux
Date: Tue, 22 Sep 2026 11:44:31 +0000
Message-ID: <565822.patch.b42e61f589a6@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822/commits/b42e61f589a6a9f98396a8165d16fae8d87ff4ad
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tsme-test/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tsme-test/default.nix b/pkgs/os-specific/linux/tsme-test/default.nix
index 6602e2ea0cae..e0ad7f4bc61e 100644
--- a/pkgs/os-specific/linux/tsme-test/default.nix
+++ b/pkgs/os-specific/linux/tsme-test/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     description = "Kernel driver to test the status of AMD TSME (Transparent Secure Memory Encryption)";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ lyn ];
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
     homepage = "https://github.com/AMDESE/mem-encryption-tests";
   };
 }
