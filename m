From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-parallel-executor: 0.3.0 -> 0.4.0
Date: Fri, 22 Aug 2025 04:11:53 +0000
Message-ID: <435764.patch.a1d86b86b20e@nixpkgs.nixlore.dev>
In-Reply-To: <435764@nixpkgs.nixlore.dev>
References: <435764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435764/commits/a1d86b86b20eb9cf826de47bb69de52acf823aa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-parallel-executor/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-parallel-executor/default.nix b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
index bcd6cbfdf548..b8fbc7798998 100644
--- a/pkgs/development/python-modules/colcon-parallel-executor/default.nix
+++ b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-parallel-executor";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-parallel-executor";
     tag = version;
-    hash = "sha256-uhVl1fqoyMF/L98PYCmM6m7+52c4mWj2qlna5sz/RxE=";
+    hash = "sha256-JjpVhBpkVNFOsTnY8vEqIre4Hzwg+eDYwrR2iaIC5TA=";
   };
   build-system = [ setuptools ];
 
