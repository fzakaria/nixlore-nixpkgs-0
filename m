From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dpdk: add stepbrodb to maintainers
Date: Tue, 23 Jun 2026 14:17:32 +0000
Message-ID: <534604.patch.7f81f12bc73e@nixpkgs.nixlore.dev>
In-Reply-To: <534604@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604/commits/7f81f12bc73e36d7bf76e944b7fd2156edf6dd44
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpdk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 24434ed3aa0e..45895af76e35 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       mic92
+      stepbrobd
       zhaofengli
     ];
   };
