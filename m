From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.asciitree: 0.3.3 -> 1.0.0
Date: Tue, 27 Oct 2026 10:25:53 +0000
Message-ID: <579615.patch.2e2728f2aa99@nixpkgs.nixlore.dev>
In-Reply-To: <579615@nixpkgs.nixlore.dev>
References: <579615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579615/commits/2e2728f2aa9913333123969fd5c91099930f8a29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asciitree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asciitree/default.nix b/pkgs/development/python-modules/asciitree/default.nix
index 710fc3ffec82..b04d3b187036 100644
--- a/pkgs/development/python-modules/asciitree/default.nix
+++ b/pkgs/development/python-modules/asciitree/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "asciitree";
-  version = "0.3.3";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mbr";
     repo = "asciitree";
     rev = version;
-    hash = "sha256-AaLDO27W6fGHGU11rRpBf5gg1we+9SS1MEJdFP2lPBw=";
+    hash = "sha256-67GWk6K2AyEyt5lzL0LMRnY+Uxtsig6ld2rNTvZe5ro=";
   };
 
   build-system = [ setuptools ];
