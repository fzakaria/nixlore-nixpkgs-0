From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuma-cp: 2.14.4 -> 2.14.5
Date: Wed, 23 Sep 2026 00:05:05 +0000
Message-ID: <566042.patch.f43bffb25fd6@nixpkgs.nixlore.dev>
In-Reply-To: <566042@nixpkgs.nixlore.dev>
References: <566042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566042/commits/f43bffb25fd64f7dfc982de082a065f34c0070e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuma/package.nix b/pkgs/by-name/ku/kuma/package.nix
index b5296d479b5c..7ded7a09d89d 100644
--- a/pkgs/by-name/ku/kuma/package.nix
+++ b/pkgs/by-name/ku/kuma/package.nix
@@ -17,17 +17,17 @@
 
 buildGo127Module rec {
   inherit pname;
-  version = "2.14.4";
+  version = "2.14.5";
   tags = lib.optionals enableGateway [ "gateway" ];
 
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
     tag = "v${version}";
-    hash = "sha256-bbksijrOdruF/ZHaxS16aEnm0dKo2XoReIkOfFGngeM=";
+    hash = "sha256-vMoCH/lGqJBmzDzAc0S5K/ubxeiWC1PVlQ0q2XLO5FA=";
   };
 
-  vendorHash = "sha256-kzUD5WK95NBOtW0jSQ+gXLjVzUyr2u7kOneqAHCGZJc=";
+  vendorHash = "sha256-RdJ1eLlYSaKrbVguAWu/tXjExIbNlBWKjSKfheegxsk=";
 
   # no test files
   doCheck = false;
