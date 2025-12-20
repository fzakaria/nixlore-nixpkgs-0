From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastversion: 3.5.12 -> 3.6.2
Date: Sat, 20 Dec 2025 14:06:07 +0000
Message-ID: <472715.patch.706910a9e5ea@nixpkgs.nixlore.dev>
In-Reply-To: <472715@nixpkgs.nixlore.dev>
References: <472715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472715/commits/706910a9e5eac3a367e2345803c21731f94b1c9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index ea91c14851cc..2b8deaaca7a4 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.5.12";
+  version = "3.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
     tag = "v${version}";
-    hash = "sha256-0yq4rH5okkfbZRxIowClVSV9ihFMCnhRxqwUpMPFDyk=";
+    hash = "sha256-2gP/s7bJ6aapCEbHf6JZiG+9XRaVxYwRU8fgGtixbV8=";
   };
 
   build-system = [ setuptools ];
