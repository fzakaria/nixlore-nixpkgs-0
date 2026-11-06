From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dpdk: 26.03 -> 26.07
Date: Fri, 06 Nov 2026 22:23:00 +0000
Message-ID: <584183.patch.adb34b957781@nixpkgs.nixlore.dev>
In-Reply-To: <584183@nixpkgs.nixlore.dev>
References: <584183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584183/commits/adb34b957781c94663d3a0d1faa7508f150e423d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2742ec6b31e7f96009d3338e56dee19a505208c)
---
 pkgs/by-name/dp/dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 45895af76e35..46620e2087ac 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dpdk";
-  version = "26.03";
+  version = "26.07";
 
   src = fetchurl {
     url = "https://fast.dpdk.org/rel/dpdk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hJiSArvg+67rYvj9xj9pGICsC2bNDcZMFnhDxZ2ynSw=";
+    hash = "sha256-cUGotbrZ19llSDrA11MXrAwh3O4dE9NzaTxlX54/q+Y=";
   };
 
   __structuredAttrs = true;
