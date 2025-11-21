From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osxphotos: 0.73.4 -> 0.74.1
Date: Fri, 21 Nov 2025 16:00:55 +0000
Message-ID: <463793.patch.dd2383b69953@nixpkgs.nixlore.dev>
In-Reply-To: <463793@nixpkgs.nixlore.dev>
References: <463793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463793/commits/dd2383b69953c491bb1498239023bfef5d3b3098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 75731734a6eb..bab78d0ae7cd 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "osxphotos";
-  version = "0.73.4";
+  version = "0.74.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "osxphotos";
     tag = "v${version}";
-    hash = "sha256-KZrTGnAAPZWzEx3qj+/rkHdmI/pOfQVW/IIL+DCs8eM=";
+    hash = "sha256-iX+6zJNpLm4RBwjACHsRYyepRrifeKqy/GDbLrl8ZEA=";
   };
 
   build-system = [ setuptools ];
