From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] togglcli: add writableTmpDirAsHomeHook
Date: Sun, 15 Nov 2026 21:37:56 +0000
Message-ID: <588765.patch.ef484501e44d@nixpkgs.nixlore.dev>
In-Reply-To: <588765@nixpkgs.nixlore.dev>
References: <588765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588765/commits/ef484501e44dc562da34e6d8b14f88f592451d2d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/togglcli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/togglcli/default.nix b/pkgs/development/python-modules/togglcli/default.nix
index f42e14ecfc44..80fdbe3ff5a0 100644
--- a/pkgs/development/python-modules/togglcli/default.nix
+++ b/pkgs/development/python-modules/togglcli/default.nix
@@ -25,6 +25,7 @@
   pytest-mock,
   pytestCheckHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -68,6 +69,7 @@ buildPythonPackage rec {
     pytest-mock
     pytestCheckHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
   versionCheckProgram = "${placeholder "out"}/bin/toggl";
 
