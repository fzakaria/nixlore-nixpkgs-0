From: "Ryan Butler" <thebutlah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enable cargo-bitbake on aarch64 hosts
Date: Sat, 25 Apr 2026 05:36:24 +0000
Message-ID: <513274.patch.f409ffe6c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <513274@nixpkgs.nixlore.dev>
References: <513274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513274/commits/f409ffe6c4e051eda09ec1b1523deac76ef78f1a
X-GitHub-Login: TheButlah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bitbake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-bitbake/package.nix b/pkgs/by-name/ca/cargo-bitbake/package.nix
index 260cdd9e54ac..99d75bbb768d 100644
--- a/pkgs/by-name/ca/cargo-bitbake/package.nix
+++ b/pkgs/by-name/ca/cargo-bitbake/package.nix
@@ -31,6 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [ rvarago ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
   };
 })
