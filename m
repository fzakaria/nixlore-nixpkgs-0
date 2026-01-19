From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imapclient: 3.0.1 -> 3.1.0
Date: Mon, 19 Jan 2026 23:06:12 +0000
Message-ID: <481788.patch.ba5c887d071d@nixpkgs.nixlore.dev>
In-Reply-To: <481788@nixpkgs.nixlore.dev>
References: <481788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481788/commits/ba5c887d071dd5f1c3b78c7f6accaf35871f38c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imapclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
index f46f0b2f34a4..5e3aa2bc0635 100644
--- a/pkgs/development/python-modules/imapclient/default.nix
+++ b/pkgs/development/python-modules/imapclient/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "imapclient";
-  version = "3.0.1";
+  version = "3.1.0";
 
   format = "setuptools";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "mjs";
     repo = "imapclient";
     tag = version;
-    hash = "sha256-WY3OLPUwixrL2NSLfNBSSNMXJEoYBL+O6KoglU3Cz9g=";
+    hash = "sha256-J+pB+jXAoZItvaR8o+97sETFYxWj+uslmvsAe/Q0Gzc=";
   };
 
   propagatedBuildInputs = [ six ];
