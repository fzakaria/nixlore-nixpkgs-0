From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pysdl3.passthru.docfiles: 0.9.11b0 -> 0.9.11b1
Date: Sun, 03 May 2026 23:27:48 +0000
Message-ID: <516273.patch.979abde7fb20@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273/commits/979abde7fb200013f4ceb6aa06273f72ce4ad4a8
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl3/docfiles/darwin.nix  | 4 ++--
 pkgs/development/python-modules/pysdl3/docfiles/linux.nix   | 4 ++--
 pkgs/development/python-modules/pysdl3/docfiles/windows.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
index 00233a6210e3..7faa8b3c11ee 100644
--- a/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
+++ b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 let
-  version = "0.9.11b0";
+  version = "0.9.11b1";
 in
 stdenv.mkDerivation {
   pname = "Darwin-Docs.py";
   inherit version;
   src = fetchurl {
     url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Darwin-Docs.py";
-    hash = "sha256-ga0ebb9zIPI5+Qza8APs0kbCxUIxqCmXRO/R8uWASOg=";
+    hash = "sha256-gumVIn/st/mgdPpQA/BLZD0sI5qLf1EJRQ90rKLXjvQ=";
   };
 }
diff --git a/pkgs/development/python-modules/pysdl3/docfiles/linux.nix b/pkgs/development/python-modules/pysdl3/docfiles/linux.nix
index ef2ea4af422b..b9aba0d3edd8 100644
--- a/pkgs/development/python-modules/pysdl3/docfiles/linux.nix
+++ b/pkgs/development/python-modules/pysdl3/docfiles/linux.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 let
-  version = "0.9.11b0";
+  version = "0.9.11b1";
 in
 stdenv.mkDerivation {
   pname = "Linux-Docs.py";
   inherit version;
   src = fetchurl {
     url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Linux-Docs.py";
-    hash = "sha256-ldx6r0KKNl1mkohTkaEG4rawf4VjHeJvNUdPkmrAkYA=";
+    hash = "sha256-7Uc1kfbfizpRmAr5h3rpTX565wvbZfbbbYcJh9s96DY=";
   };
 }
diff --git a/pkgs/development/python-modules/pysdl3/docfiles/windows.nix b/pkgs/development/python-modules/pysdl3/docfiles/windows.nix
index f78ab7ca44a5..8f0c795ee5f2 100644
--- a/pkgs/development/python-modules/pysdl3/docfiles/windows.nix
+++ b/pkgs/development/python-modules/pysdl3/docfiles/windows.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 let
-  version = "0.9.11b0";
+  version = "0.9.11b1";
 in
 stdenv.mkDerivation {
   pname = "Windows-Docs.py";
   inherit version;
   src = fetchurl {
     url = "https://github.com/Aermoss/PySDL3/releases/download/v${version}/Windows-Docs.py";
-    hash = "sha256-bBwETA9/ph0zXVNad9zMkQvfq1MmFJ08tCV+mUPwlXQ=";
+    hash = "sha256-55Ti6HUzlptSf9ozaz0kmYMz+6EAcOcnZ0R64rZYISY=";
   };
 }
