From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/53] python3Packages.triggercmd: 0.0.27 -> 0.0.36
Date: Thu, 04 Sep 2025 14:03:57 +0000
Message-ID: <440176.patch.e4a9852052e5@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/e4a9852052e5cb40c7d30d1330eda0e3255cdc46
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triggercmd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/triggercmd/default.nix b/pkgs/development/python-modules/triggercmd/default.nix
index 760a72323be1..ee2f6647a02b 100644
--- a/pkgs/development/python-modules/triggercmd/default.nix
+++ b/pkgs/development/python-modules/triggercmd/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "triggercmd";
-  version = "0.0.27";
+  version = "0.0.36";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4MTRtDo4kD/1Bifw8wx++TZ3K2M4TMVRyvwqGL5cHC8=";
+    hash = "sha256-ky6U0iAoxQMewh+gB7gBG61PuxUnOONe92io6iygGQU=";
   };
 
   build-system = [ setuptools ];
