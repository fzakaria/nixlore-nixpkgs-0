From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: 3.8.174 -> 3.8.193
Date: Fri, 05 Sep 2025 06:09:38 +0000
Message-ID: <440335.patch.7c6b85df3922@nixpkgs.nixlore.dev>
In-Reply-To: <440335@nixpkgs.nixlore.dev>
References: <440335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440335/commits/7c6b85df39222a65c3b72411629ce7bb6241d786
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 869cc9b58dc5..4c04108faee4 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -13,6 +13,7 @@
   opencv-python,
   pandas,
   pillow,
+  polars,
   psutil,
   py-cpuinfo,
   pyyaml,
@@ -32,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "ultralytics";
-  version = "8.3.174";
+  version = "8.3.193";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
     tag = "v${version}";
-    hash = "sha256-wQ16e67ldrV8KwAXoLyxqzx9DG+LAmU5Mt+65dQzUkY=";
+    hash = "sha256-5+QSRQcfzxy/m197wUgMc6C1EwcNLpfZLN5V3cSrY8c=";
   };
 
   build-system = [ setuptools ];
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     opencv-python
     pandas
     pillow
+    polars
     psutil
     py-cpuinfo
     pyyaml
