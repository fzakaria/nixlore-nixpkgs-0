From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyafaray: add riscv64-linux support
Date: Mon, 12 Oct 2026 14:10:22 +0000
Message-ID: <573209.patch.55060abfc362@nixpkgs.nixlore.dev>
In-Reply-To: <573209@nixpkgs.nixlore.dev>
References: <573209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573209/commits/55060abfc362fd18a04f101638e710e9b69aa8be
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyafaray/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libyafaray/package.nix b/pkgs/by-name/li/libyafaray/package.nix
index 9ec73da92847..0390ed9a7524 100644
--- a/pkgs/by-name/li/libyafaray/package.nix
+++ b/pkgs/by-name/li/libyafaray/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation {
     license = lib.licenses.lgpl21;
     platforms = [
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-linux"
     ];
   };
