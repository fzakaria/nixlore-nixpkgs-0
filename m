From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nengo-gui: 0.4.9 -> 0.6.0
Date: Mon, 01 Jun 2026 05:16:29 +0000
Message-ID: <526618.patch.28e92484ee91@nixpkgs.nixlore.dev>
In-Reply-To: <526618@nixpkgs.nixlore.dev>
References: <526618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526618/commits/28e92484ee914b3f0405c020c3f7bf9f69a4f354
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nengo-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index a61fa2b12bbd..4dae2a5ba341 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "nengo-gui";
-  version = "0.4.9";
+  version = "0.6.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "nengo";
     repo = "nengo-gui";
     tag = "v${version}";
-    sha256 = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
+    sha256 = "sha256-nm5rHXKTzVxrhEJ/ajEFC7yMzYicn+5ubeB2fHhoLys=";
   };
 
   propagatedBuildInputs = with python3Packages; [ nengo ];
