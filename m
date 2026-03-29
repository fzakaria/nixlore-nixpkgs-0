From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemrb: 0.9.4 -> 0.9.5
Date: Sun, 29 Mar 2026 08:42:42 +0000
Message-ID: <504634.patch.8659e7377e91@nixpkgs.nixlore.dev>
In-Reply-To: <504634@nixpkgs.nixlore.dev>
References: <504634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504634/commits/8659e7377e91b6bb7201704a72e1b0445294ba0e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On #502882, the merge of master into this branch breaks our lint checks,
so doing it manually here instead.
---
 pkgs/by-name/ge/gemrb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemrb/package.nix b/pkgs/by-name/ge/gemrb/package.nix
index 47a387596137..c06f9a1d3ef1 100644
--- a/pkgs/by-name/ge/gemrb/package.nix
+++ b/pkgs/by-name/ge/gemrb/package.nix
@@ -29,13 +29,13 @@
 # Additionally, when gemrb adds support for the EE games, libvlc will be needed anyway.
 
 let
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "gemrb";
     repo = "gemrb";
     rev = "v${version}";
-    hash = "sha256-+aPnOJQGRblqcrblVU5ZwA8CZqeT19rxEtn3GLuofYU=";
+    hash = "sha256-gPtmJb3GhBrvP1vy933wPPy+n3BwBIbJ2o8VV674Mso=";
   };
 
   icons = runCommand "gemrb-icons" { nativeBuildInputs = [ imagemagick ]; } ''
