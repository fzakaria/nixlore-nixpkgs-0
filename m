From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.motionblinds: 0.6.31 -> 0.6.32
Date: Fri, 04 Dec 2026 11:12:13 +0000
Message-ID: <597467.patch.6ca09b4d7973@nixpkgs.nixlore.dev>
In-Reply-To: <597467@nixpkgs.nixlore.dev>
References: <597467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597467/commits/6ca09b4d797389369f882a63dbc7be4ce85c8929
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/motion-blinds/compare/0.6.31...0.6.32

Changelog: https://github.com/starkillerOG/motion-blinds/releases/tag/0.6.32
---
 pkgs/development/python-modules/motionblinds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/motionblinds/default.nix b/pkgs/development/python-modules/motionblinds/default.nix
index e4782e18ba8a..c9fc7247b8ae 100644
--- a/pkgs/development/python-modules/motionblinds/default.nix
+++ b/pkgs/development/python-modules/motionblinds/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "motionblinds";
-  version = "0.6.31";
+  version = "0.6.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "motion-blinds";
     tag = version;
-    hash = "sha256-gYyPHdOFGWMlXsB0+vBYnAqmEzeHRSKcVtNpedmo0xE=";
+    hash = "sha256-07ECygxED5ZKqbeay7qOXdNYiJ8gv7cK9gUTr5CKEeY=";
   };
 
   build-system = [ setuptools ];
