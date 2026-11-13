From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-venice: 0.9.0 -> 0.9.1
Date: Fri, 13 Nov 2026 03:10:38 +0000
Message-ID: <587488.patch.1686e8e81028@nixpkgs.nixlore.dev>
In-Reply-To: <587488@nixpkgs.nixlore.dev>
References: <587488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587488/commits/1686e8e81028a3f8e8d7ac9ba4776d310f91c60b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-venice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-venice/default.nix b/pkgs/development/python-modules/llm-venice/default.nix
index 2253ba38b4ac..06dfdf4dc4f0 100644
--- a/pkgs/development/python-modules/llm-venice/default.nix
+++ b/pkgs/development/python-modules/llm-venice/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "llm-venice";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ar-jan";
     repo = "llm-venice";
     tag = version;
-    hash = "sha256-jshOfbZUccmK6sRCDTzkE7tOKX2ILue93Jp2GFoGTxY=";
+    hash = "sha256-7tkPmp/+A4cDouHMSY9AzemXB+jwOW3FwL0OsD/mZl8=";
   };
 
   build-system = [ setuptools ];
