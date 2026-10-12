From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cernlib: add riscv64-linux support
Date: Mon, 12 Oct 2026 09:28:20 +0000
Message-ID: <573126.patch.00146d0e55aa@nixpkgs.nixlore.dev>
In-Reply-To: <573126@nixpkgs.nixlore.dev>
References: <573126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573126/commits/00146d0e55aab825cbbf22fc544b295e7c375bdf
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cernlib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ce/cernlib/package.nix b/pkgs/by-name/ce/cernlib/package.nix
index e964d8815677..36a4fb43824e 100644
--- a/pkgs/by-name/ce/cernlib/package.nix
+++ b/pkgs/by-name/ce/cernlib/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
     platforms = [
       "aarch64-linux"
       "i686-linux"
+      "riscv64-linux"
       "x86_64-linux"
     ];
     maintainers = with lib.maintainers; [ veprbl ];
