From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemrb: 0.9.4 -> 0.9.5
Date: Tue, 24 Mar 2026 00:39:47 +0000
Message-ID: <502882.patch.2fad7b4dcc04@nixpkgs.nixlore.dev>
In-Reply-To: <502882@nixpkgs.nixlore.dev>
References: <502882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502882/commits/2fad7b4dcc0434458ea3de40df55d085717c0f9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
