From: "Ruya" <junaidtitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] cozempic: 1.8.34
Date: Thu, 16 Apr 2026 08:57:14 +0000
Message-ID: <510534.patch.0ff40c757d85@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/0ff40c757d85f0730636ac1a0f4a824eafa1e9ff
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 1fb3e93c3269..8443e21783b2 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.33";
+  version = "1.8.34";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-K0vX2Q1rJw78+4isTOLPTrlzaLnUMTTp6/1rTQLMbfI=";
+    hash = "sha256-WhzGI5ye71M/qwtlttqeL4j2O6Py8GxNfSxs/e2Vqc8=";
   };
 
   build-system = [ python3Packages.setuptools ];
