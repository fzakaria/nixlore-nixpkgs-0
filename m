From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] add-astm ran nix fmt
Date: Sun, 16 Nov 2025 05:30:03 +0000
Message-ID: <462139.patch.d3f888fbe6fd@nixpkgs.nixlore.dev>
In-Reply-To: <462139@nixpkgs.nixlore.dev>
References: <462139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139/commits/d3f888fbe6fdb6f8987b6c1dd61184ec554e65e6
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 10 +++++-----
 pkgs/by-name/as/astm/package.nix | 13 +++++++------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbc7842d03ee..2e07bbd256ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5804,11 +5804,6 @@
     githubId = 97746;
     name = "Raphael Das Gupta";
   };
-  ritishDas = {
-    email = "ritishdas116@outlook.com";
-    name = "Ritish";
-    github = "ritishDas";
-  };
   das_j = {
     email = "janne@hess.ooo";
     matrix = "@janne.hess:helsinki-systems.de";
@@ -22211,6 +22206,11 @@
       { fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257"; }
     ];
   };
+  ritishDas = {
+    email = "ritishdas116@outlook.com";
+    name = "Ritish";
+    github = "ritishDas";
+  };
   rixed = {
     email = "rixed-github@happyleptic.org";
     github = "rixed";
diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
index b748cb883efd..51168442778c 100644
--- a/pkgs/by-name/as/astm/package.nix
+++ b/pkgs/by-name/as/astm/package.nix
@@ -1,8 +1,9 @@
-{ stdenv
-, gcc
-, lib
-, nlohmann_json
-, fetchFromGitHub,
+{
+  stdenv,
+  gcc,
+  lib,
+  nlohmann_json,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation {
@@ -11,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchFromGitHub {
     owner = "ritishDas";
-   rev = "master";
+    rev = "master";
     repo = "astm";
     hash = "sha256-ZBg2MHAD5CVzaG4kwO447I78x/ZZKoJw/6ZFYp5EW9w=";
   };
