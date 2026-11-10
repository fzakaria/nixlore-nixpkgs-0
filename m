From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.restrictedpython: 8.5 -> 9.0
Date: Tue, 10 Nov 2026 10:29:56 +0000
Message-ID: <586037.patch.a43c202df73d@nixpkgs.nixlore.dev>
In-Reply-To: <586037@nixpkgs.nixlore.dev>
References: <586037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586037/commits/a43c202df73dad9a7cf5bce8c21e95d5f58125f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/restrictedpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/restrictedpython/default.nix b/pkgs/development/python-modules/restrictedpython/default.nix
index 950761437980..9bba626fa287 100644
--- a/pkgs/development/python-modules/restrictedpython/default.nix
+++ b/pkgs/development/python-modules/restrictedpython/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "restrictedpython";
-  version = "8.5";
+  version = "9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "RestrictedPython";
     tag = version;
-    hash = "sha256-SOvKMhpmA5PnuR01o6MfHApRmd0jJ/qjabPWptnByrU=";
+    hash = "sha256-H3OyPzeWIs05AevE1Uiee9B/CnfGRoGJpARHlNvwF7I=";
   };
 
   postPatch = ''
