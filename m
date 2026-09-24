From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybigwig: 0.3.25 -> 0.3.26
Date: Thu, 24 Sep 2026 16:51:20 +0000
Message-ID: <566576.patch.8e9f1bf375b4@nixpkgs.nixlore.dev>
In-Reply-To: <566576@nixpkgs.nixlore.dev>
References: <566576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566576/commits/8e9f1bf375b42b62eb6d4de3fc29e17362412168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index 7b82f2ecea42..8a5fddb32061 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pybigwig";
-  version = "0.3.25";
+  version = "0.3.26";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deeptools";
     repo = "pyBigWig";
     tag = version;
-    hash = "sha256-Vq/QdJg2qObJ49lHZ4RjULfI0f7pScLRWGW8NBZoMAw=";
+    hash = "sha256-JQ1A4wY1EwTXeSOeXy3YzLv45mdHUngjk01bf7slAzw=";
   };
 
   buildInputs = [ zlib ];
