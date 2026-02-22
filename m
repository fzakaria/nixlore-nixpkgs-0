From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spyder: 6.1.2 -> 6.1.5
Date: Sun, 22 Feb 2026 11:03:43 +0000
Message-ID: <492996.patch.65f33328bfd0@nixpkgs.nixlore.dev>
In-Reply-To: <492996@nixpkgs.nixlore.dev>
References: <492996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492996/commits/65f33328bfd0e9c3d7fbdae3c790deb2de31701f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spyder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index dcfda2d4e559..aabda8600a55 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -61,12 +61,12 @@
 
 buildPythonPackage rec {
   pname = "spyder";
-  version = "6.1.2";
+  version = "6.1.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-bgkiihfqqIHnYes5gvIvAdQ7arUAm7NmGLaqnP/Ml40=";
+    hash = "sha256-XS+LIAB4ZbQWwCmxo/Mnqy/5PAr14rnBi/htPYg+Mis=";
   };
 
   patches = [ ./dont-clear-pythonpath.patch ];
