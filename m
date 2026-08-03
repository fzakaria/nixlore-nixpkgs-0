From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nsz: 4.6.1 -> 5.0.0
Date: Mon, 03 Aug 2026 00:45:09 +0000
Message-ID: <548627.patch.858ed4563bd2@nixpkgs.nixlore.dev>
In-Reply-To: <548627@nixpkgs.nixlore.dev>
References: <548627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548627/commits/858ed4563bd27571b53ee5464d47300153f814d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nsz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nsz/default.nix b/pkgs/development/python-modules/nsz/default.nix
index 52bab65baa65..60ab34a65327 100644
--- a/pkgs/development/python-modules/nsz/default.nix
+++ b/pkgs/development/python-modules/nsz/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "nsz";
-  version = "4.6.1";
+  version = "5.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "nicoboss";
     repo = "nsz";
     tag = version;
-    hash = "sha256-ch4HzQFa95o3HMsi7R0LpPWmhN/Z9EYfrmCdUZLwPSE=";
+    hash = "sha256-vYUHbPoE5dCJX1lVTm+3rATCC+nuIcRPD6vPPCsndAs=";
   };
 
   propagatedBuildInputs = [
