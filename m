From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qualysclient: 0.0.4.8.3 -> 0.0.4.8.4
Date: Wed, 25 Feb 2026 22:08:41 +0000
Message-ID: <494167.patch.8db15c11411c@nixpkgs.nixlore.dev>
In-Reply-To: <494167@nixpkgs.nixlore.dev>
References: <494167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494167/commits/8db15c11411c1f38482f5c39679705a702c6a428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qualysclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qualysclient/default.nix b/pkgs/development/python-modules/qualysclient/default.nix
index ebd9aad0ae63..08278b388c88 100644
--- a/pkgs/development/python-modules/qualysclient/default.nix
+++ b/pkgs/development/python-modules/qualysclient/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "qualysclient";
-  version = "0.0.4.8.3";
+  version = "0.0.4.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "woodtechie1428";
     repo = "qualysclient";
     tag = "v${version}";
-    hash = "sha256-+SZICysgSC4XeXC9CCl6Yxb47V9c1eMp7KcpH8J7kK0=";
+    hash = "sha256-2m/WHxkomHBudWpFpsgXHN8n+hfLU+lf9fvxhh/3HjA=";
   };
 
   postPatch = ''
