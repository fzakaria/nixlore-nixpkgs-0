From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ykush: 1.2.5 -> 1.4.0
Date: Sun, 28 Dec 2025 17:43:21 +0000
Message-ID: <474848.patch.add04f888ff0@nixpkgs.nixlore.dev>
In-Reply-To: <474848@nixpkgs.nixlore.dev>
References: <474848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474848/commits/add04f888ff0510f0ae9357aa0d66bafcad8399b
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds new commands for the latest functionalities brought by YKUSHXS firmware version 1.1.0.
---
 pkgs/by-name/yk/ykush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
index 778f19deee39..f8507e20849f 100644
--- a/pkgs/by-name/yk/ykush/package.nix
+++ b/pkgs/by-name/yk/ykush/package.nix
@@ -8,15 +8,15 @@
 }:
 stdenv.mkDerivation (final: {
   pname = "ykushcmd";
-  version = "1.2.5";
+  version = "1.4.0";
 
   buildInputs = [ libusb1 ];
 
   src = fetchFromGitHub {
     owner = "yepkit";
     repo = "ykush";
-    tag = "${final.version}";
-    hash = "sha256-FbqlXh8A5hzpthBE3jZ1LLOMs4WcEGke3sOZi9vmZF8=";
+    tag = "v${final.version}";
+    hash = "sha256-+ssr1QHKjEdK8pFkmyHYwG9tY7YHaYcIIJUqaEXixOg=";
   };
 
   installPhase = ''
