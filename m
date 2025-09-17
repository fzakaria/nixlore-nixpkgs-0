From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.feedparser: 6.0.11 -> 6.0.12
Date: Wed, 17 Sep 2025 02:06:32 +0000
Message-ID: <443633.patch.31c5bceb7a61@nixpkgs.nixlore.dev>
In-Reply-To: <443633@nixpkgs.nixlore.dev>
References: <443633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443633/commits/31c5bceb7a61ae73b3abc3ecfb76e74ce94e4717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/feedparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 0d2035d6c719..d31dc4774e42 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "feedparser";
-  version = "6.0.11";
+  version = "6.0.12";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ydBAe2TG8qBl0OuyksKzXAEFDMDcM3V0Yaqr3ExBhNU=";
+    hash = "sha256-ZPds6Qrj6O9dHt4PjTtQzia8znHdiuXoKxzS1KX5Qig=";
   };
 
   nativeBuildInputs = [ setuptools ];
