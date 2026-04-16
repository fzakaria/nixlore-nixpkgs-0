From: "Ruya" <junaidtitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] cozempic: 1.8.17 -> 1.8.18
Date: Thu, 16 Apr 2026 08:57:12 +0000
Message-ID: <510534.patch.cd77c7300459@nixpkgs.nixlore.dev>
In-Reply-To: <510534@nixpkgs.nixlore.dev>
References: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534/commits/cd77c7300459d8cbb9f37e4c28a7c6f816bfaae8
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozempic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozempic/package.nix b/pkgs/by-name/co/cozempic/package.nix
index 0003240662a9..a10ae73ffa04 100644
--- a/pkgs/by-name/co/cozempic/package.nix
+++ b/pkgs/by-name/co/cozempic/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "cozempic";
-  version = "1.8.17";
+  version = "1.8.18";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ndCbf0FuHs57ksBKf2HSVexLkB7hX1S+0bLY3sMHsqQ=";
+    hash = "sha256-2iw3y4XBZSsWryfzWT/EiQsejYeMLfB4jaJ90ZXaHLE=";
   };
 
   build-system = [ python3Packages.setuptools ];
