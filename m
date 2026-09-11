From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zhong-hong-hvac: 1.0.19 -> 1.0.21
Date: Fri, 11 Sep 2026 03:51:43 +0000
Message-ID: <562121.patch.e81ce4670628@nixpkgs.nixlore.dev>
In-Reply-To: <562121@nixpkgs.nixlore.dev>
References: <562121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562121/commits/e81ce467062829fdf4547bafb0b361d86509605a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zhong-hong-hvac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zhong-hong-hvac/default.nix b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
index aa3c44a796b3..92814747777e 100644
--- a/pkgs/development/python-modules/zhong-hong-hvac/default.nix
+++ b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zhong-hong-hvac";
-  version = "1.0.19";
+  version = "1.0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crhan";
     repo = "ZhongHongHVAC";
     tag = "v${version}";
-    hash = "sha256-MRtjQ2l5w/iDungzfNNWPGC4lTkmz+aWiny4kqG/Y3A=";
+    hash = "sha256-epU8ll8CCgc6ICxKr0duebX8wrtnXOPvADftk8EJsdw=";
   };
 
   build-system = [ poetry-core ];
