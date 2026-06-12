From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wlvncc: 0-unstable-2025-07-07 -> 0-unstable-2026-04-29
Date: Fri, 12 Jun 2026 21:13:35 +0000
Message-ID: <531152.patch.8bf725a2cfa0@nixpkgs.nixlore.dev>
In-Reply-To: <531152@nixpkgs.nixlore.dev>
References: <531152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531152/commits/8bf725a2cfa06cf368fbd81b11edfd2564fffb27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/wlvncc/compare/bc6063aeacd4fbe9ac8f58f4ba3c5388b3e1f1f2...cc0abf87c37920540f2439a556e6a480c28f8f46
(cherry picked from commit 1bbd587ee37deb7069f862053e6d146df655b884)
---
 pkgs/by-name/wl/wlvncc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index 33209a300ed9..b2abde634167 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "0-unstable-2025-07-07";
+  version = "0-unstable-2026-04-29";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "wlvncc";
-    rev = "bc6063aeacd4fbe9ac8f58f4ba3c5388b3e1f1f2";
-    hash = "sha256-Udu/CtrNBqnlgZCK2cS8VWNTfHJGXdijTnNIWnAW2Nw=";
+    rev = "cc0abf87c37920540f2439a556e6a480c28f8f46";
+    hash = "sha256-VPZJd4/yerWZeLl+NVH1EDtSokeS/XMS6lQUXOn9a7Q=";
   };
 
   nativeBuildInputs = [
