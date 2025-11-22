From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.urwid: remove disabled
Date: Sat, 22 Nov 2025 19:01:23 +0000
Message-ID: <464070.patch.5b9bfb458c1d@nixpkgs.nixlore.dev>
In-Reply-To: <464070@nixpkgs.nixlore.dev>
References: <464070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464070/commits/5b9bfb458c1d170c1c13106fdd84c79e36b3acfd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index e6ec53e0e3f0..ac871f2fca96 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -7,7 +7,6 @@
   pygobject3,
   pyserial,
   pytestCheckHook,
-  pythonOlder,
   pyzmq,
   setuptools,
   setuptools-scm,
@@ -23,8 +22,6 @@ buildPythonPackage rec {
   version = "3.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "urwid";
     repo = "urwid";
