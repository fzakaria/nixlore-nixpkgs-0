From: "jim3692" <jim3692@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtslib-fb: 2.2.3 -> 2.2.4
Date: Tue, 10 Mar 2026 08:08:04 +0000
Message-ID: <498478.patch.8ffb3c6ed2bd@nixpkgs.nixlore.dev>
In-Reply-To: <498478@nixpkgs.nixlore.dev>
References: <498478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498478/commits/8ffb3c6ed2bd80bed817e5253e2ed0e8aa7deaaf
X-GitHub-Login: jim3692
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
