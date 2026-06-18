From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmpppy: 0.7.3 -> 0.7.4
Date: Thu, 18 Jun 2026 05:55:46 +0000
Message-ID: <532890.patch.350ae4fabf7e@nixpkgs.nixlore.dev>
In-Reply-To: <532890@nixpkgs.nixlore.dev>
References: <532890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532890/commits/350ae4fabf7eccff26d1ca0530ef4f801b2d0e34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmpppy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xmpppy/default.nix b/pkgs/development/python-modules/xmpppy/default.nix
index 6a8ff89b9071..67f4a81b1184 100644
--- a/pkgs/development/python-modules/xmpppy/default.nix
+++ b/pkgs/development/python-modules/xmpppy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "xmpppy";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xmpppy";
     repo = "xmpppy";
     tag = version;
-    hash = "sha256-DsASZi5eCm52gN9K59NA6Nmrwyue6ONYk/bF8khCoDs=";
+    hash = "sha256-wg7mxNHQ1+cFDLmHNafwQ2+45Jiqy36uZh28Ksu0k7Y=";
   };
 
   dependencies = [ six ];
