From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages.rebar3: 3.27.1 -> 3.27.3
Date: Tue, 13 Oct 2026 17:11:24 +0000
Message-ID: <573691.patch.708b5ac6e672@nixpkgs.nixlore.dev>
In-Reply-To: <573691@nixpkgs.nixlore.dev>
References: <573691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573691/commits/708b5ac6e672693dd2b3744df40268c8d48e5447
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/rebar3/releases/tag/3.27.3
(cherry picked from commit ddbe35f00f782966903e1a940422981508edc2dd)
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 83b1fb6aa644..d8fee64abeb4 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -19,7 +19,7 @@ let
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
     pname = "rebar3";
-    version = "3.27.1";
+    version = "3.27.3";
 
     # How to obtain `sha256`:
     # nix-prefetch-url --unpack https://github.com/erlang/rebar3/archive/${version}.tar.gz
@@ -27,7 +27,7 @@ let
       owner = "erlang";
       repo = "rebar3";
       tag = version;
-      sha256 = "sQf8kI2+vYHU9AWqnpSvmA8z2XHZz0aEJdeX/m+nvf8=";
+      sha256 = "Om6c2cpeFCdPAemeA965YxKXhasHbx3gHVgSh+jO2TI=";
     };
 
     buildInputs = [ erlang ];
