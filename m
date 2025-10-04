From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python313Packages.libpyvivotek: 0.4.0 -> 0.6.1
Date: Sat, 04 Oct 2025 14:59:32 +0000
Message-ID: <448555.patch.89503ae9bf39@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/89503ae9bf39a6bd665338eb9eeef46af0a9c2c8
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HarlemSquirrel/python-vivotek/compare/v0.4.0...v0.6.1
---
 pkgs/development/python-modules/libpyvivotek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpyvivotek/default.nix b/pkgs/development/python-modules/libpyvivotek/default.nix
index 7320880a1539..de2c893a15aa 100644
--- a/pkgs/development/python-modules/libpyvivotek/default.nix
+++ b/pkgs/development/python-modules/libpyvivotek/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "libpyvivotek";
-  version = "0.4.0";
+  version = "0.6.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "HarlemSquirrel";
     repo = "python-vivotek";
     rev = "v${version}";
-    sha256 = "pNlnGpDjdYE7Lxog8GGZV+UZZmfmt5bwHof5LngPQjg=";
+    sha256 = "sha256-ai+FlvyrdeLyg/PJU8T0fTtbdnlyGo6mE4AM2oRATj8=";
   };
 
   propagatedBuildInputs = [ requests ];
