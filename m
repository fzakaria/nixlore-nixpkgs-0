From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtslib-fb: 2.2.3 -> 2.2.4
Date: Thu, 12 Mar 2026 07:00:38 +0000
Message-ID: <499164.patch.2d853397d123@nixpkgs.nixlore.dev>
In-Reply-To: <499164@nixpkgs.nixlore.dev>
References: <499164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499164/commits/2d853397d123154e8799a03d9653fc55b48b8b0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib-fb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
index 18544ca09c3f..4cfe5d5ec39c 100644
--- a/pkgs/development/python-modules/rtslib-fb/default.nix
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "rtslib-fb";
-  version = "2.2.3";
+  version = "2.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "rtslib-fb";
     tag = "v${version}";
-    hash = "sha256-UGRQMdOkyPZWjXoJUsXuWqstb473KR+Sf9XHbjIdfJ8=";
+    hash = "sha256-iDnirxx+gY2vg63IevI7qmfi4l79QXaKQc/TckjG7xE=";
   };
 
   build-system = [
