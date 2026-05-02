From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: nodejs_20 EOL -> nodejs_22
Date: Sat, 02 May 2026 02:36:50 +0000
Message-ID: <515717.patch.96b75c0b9b9b@nixpkgs.nixlore.dev>
In-Reply-To: <515717@nixpkgs.nixlore.dev>
References: <515717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515717/commits/96b75c0b9b9b0c0f06785f381b5b7da5b94d5893
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #515284 for reference.

(cherry picked from commit fca9336d6dbfd0bd8df1f67398c5c6754a9bc444)
---
 pkgs/by-name/je/jellyfin-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index dde18e264903..5a9a1f0afde5 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  nodejs_20,
+  nodejs_22,
   nix-update-script,
   pkg-config,
   xcbuild,
@@ -24,7 +24,7 @@ buildNpmPackage rec {
       hash = "sha256-Nrh4BNlhJyzj9cXQ6Yr7349r5H+4r9W3aldcg9+J6dU=";
     };
 
-  nodejs = nodejs_20; # does not build with 22
+  nodejs = nodejs_22;
 
   postPatch = ''
     substituteInPlace webpack.common.js \
