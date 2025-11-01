From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kajiki: 1.0.1 -> 1.0.2
Date: Sat, 01 Nov 2025 23:39:47 +0000
Message-ID: <457666.patch.78c5b034e8c5@nixpkgs.nixlore.dev>
In-Reply-To: <457666@nixpkgs.nixlore.dev>
References: <457666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457666/commits/78c5b034e8c5053e6388af0f9fbf621be38e5526
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kajiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kajiki/default.nix b/pkgs/development/python-modules/kajiki/default.nix
index e7a0978bb415..c239604f6b90 100644
--- a/pkgs/development/python-modules/kajiki/default.nix
+++ b/pkgs/development/python-modules/kajiki/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "kajiki";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "jackrosenthal";
     repo = "kajiki";
     tag = "v${version}";
-    hash = "sha256-5qsRxKeWCndi2r1HaIX/bm92oOWU4J4eM9aud6ai8ZQ=";
+    hash = "sha256-bAgUMA9PlwsO7FRjwiKCsFffLWNU+Go1DToblmyWprk=";
   };
 
   propagatedBuildInputs = [ linetable ];
