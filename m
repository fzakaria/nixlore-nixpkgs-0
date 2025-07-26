From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam26Packages.rebar3: 3.25.0 -> 3.25.1
Date: Sat, 26 Jul 2025 16:04:11 +0000
Message-ID: <428629.patch.ce06208e965b@nixpkgs.nixlore.dev>
In-Reply-To: <428629@nixpkgs.nixlore.dev>
References: <428629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428629/commits/ce06208e965b1030757261c764ab73f7fa9cfb60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rebar3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index db9a1b5986e7..9194827e9ec3 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  version = "3.25.0";
+  version = "3.25.1";
   owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ let
       inherit owner;
       repo = pname;
       rev = version;
-      sha256 = "uiKgB+YuqKnfs9TZbnudp6TZd6ZGXfpF9c8jJffCs/U=";
+      sha256 = "Wpg8MDVwum/cBpwbcY3Cjt2JkuQHEp7wxbZKgyP6crc=";
     };
 
     buildInputs = [ erlang ];
