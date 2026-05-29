From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvis-erlang: 5.0.3 -> 5.0.4
Date: Fri, 29 May 2026 21:04:55 +0000
Message-ID: <525705.patch.f55b79048f4f@nixpkgs.nixlore.dev>
In-Reply-To: <525705@nixpkgs.nixlore.dev>
References: <525705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525705/commits/f55b79048f4f32766519630341c103652b71c9d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0ed87f7d85df97b995f572c49d7d8ebcbfa49ef)
---
 pkgs/development/beam-modules/elvis-erlang/default.nix    | 4 ++--
 pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
index c1f8d4d4d3a9..35d814fa075e 100644
--- a/pkgs/development/beam-modules/elvis-erlang/default.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/default.nix
@@ -11,12 +11,12 @@
 rebar3Relx rec {
   releaseType = "escript";
   pname = "elvis-erlang";
-  version = "5.0.3";
+  version = "5.0.4";
 
   src = fetchFromGitHub {
     owner = "inaka";
     repo = "elvis";
-    hash = "sha256-4fr44qTMSc5X12aMSAOUk2gfZcJZsaCCoBMoOg6l7zE=";
+    hash = "sha256-T1LRumm3mP6Vfv3vEiCBm7XnkcY3GvDbe0nYcaxlrGg=";
     tag = version;
   };
 
diff --git a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
index 2dfe5d698303..ba469b8248fc 100644
--- a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
@@ -34,11 +34,11 @@ let
     };
     elvis_core = builder {
       name = "elvis_core";
-      version = "5.0.3";
+      version = "5.0.4";
       src = fetchHex {
         pkg = "elvis_core";
-        version = "5.0.3";
-        sha256 = "sha256-nGWgQqVCYwB0K4mueG9ynWshjyFFyzYLi7x807Powmw=";
+        version = "5.0.4";
+        sha256 = "sha256-fgzg0yNrG1afDvE5jrJzIf2GNnJy4LFPOJDQQTrMPpo=";
       };
       beamDeps = [ katana_code ];
     };
