From: "Ruya" <junaidtitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] cozempic: 1.8.33
Date: Thu, 16 Apr 2026 08:57:13 +0000
Message-ID: <510534.patch.916b44db1478@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/916b44db1478ddb0d201b5b228477b34700672ae
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index a10ae73ffa04..1fb3e93c3269 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.18";
+  version = "1.8.33";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2iw3y4XBZSsWryfzWT/EiQsejYeMLfB4jaJ90ZXaHLE=";
+    hash = "sha256-K0vX2Q1rJw78+4isTOLPTrlzaLnUMTTp6/1rTQLMbfI=";
   };
 
   build-system = [ python3Packages.setuptools ];
