From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.rebar3: 3.27.0 -> 3.27.1
Date: Tue, 22 Sep 2026 14:41:51 +0000
Message-ID: <565876.patch.87e3e0298ba7@nixpkgs.nixlore.dev>
In-Reply-To: <565876@nixpkgs.nixlore.dev>
References: <565876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565876/commits/87e3e0298ba7032a5d4a2211a7be80c8efcd0147
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/rebar3/releases/tag/3.27.1
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 5b6941efe3b1..05d09ac2deb2 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -20,7 +20,7 @@ let
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation (finalAttrs: {
     pname = "rebar3";
-    version = "3.27.0";
+    version = "3.27.1";
 
     __structuredAttrs = true;
     strictDeps = true;
@@ -31,7 +31,7 @@ let
       owner = "erlang";
       repo = "rebar3";
       tag = finalAttrs.version;
-      sha256 = "+va3wHlAfVtl3aK6+DVkN/EgpiMxwAGUyNywaWiKTJQ=";
+      sha256 = "sQf8kI2+vYHU9AWqnpSvmA8z2XHZz0aEJdeX/m+nvf8=";
     };
 
     nativeBuildInputs = [
