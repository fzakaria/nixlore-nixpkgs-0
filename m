From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cni: add riscv64-linux support
Date: Mon, 23 Nov 2026 09:28:41 +0000
Message-ID: <592039.patch.f4d855546424@nixpkgs.nixlore.dev>
In-Reply-To: <592039@nixpkgs.nixlore.dev>
References: <592039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592039/commits/f4d855546424d989b8ca69b95297f04555ded827
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cni/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/cn/cni/package.nix b/pkgs/by-name/cn/cni/package.nix
index 72b18eea7a05..1440743380ab 100644
--- a/pkgs/by-name/cn/cni/package.nix
+++ b/pkgs/by-name/cn/cni/package.nix
@@ -34,9 +34,6 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       vdemeester
     ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux;
   };
 }
