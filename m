From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.regex: 2025.7.34 -> 2025.9.18
Date: Sat, 27 Sep 2025 16:25:09 +0000
Message-ID: <446701.patch.275f6c82702a@nixpkgs.nixlore.dev>
In-Reply-To: <446701@nixpkgs.nixlore.dev>
References: <446701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446701/commits/275f6c82702aea16ded904832cfba9c47c6c7399
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 4de467cc8a8d..d63103093516 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "regex";
-  version = "2025.7.34";
+  version = "2025.9.18";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nq2XZSF6/QSoaCLfzU7SdH3+Qm6IfaQTsV/wrCRX4ho=";
+    hash = "sha256-xbojJ0xhxv70R7pqOTMyl9DCR/UwWdugvKQVysUR7cQ=";
   };
 
   build-system = [ setuptools ];
