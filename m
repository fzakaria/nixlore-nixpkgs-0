From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: 0.19.11 -> 0.19.12
Date: Wed, 09 Dec 2026 15:30:05 +0000
Message-ID: <599880.patch.785cf1b71663@nixpkgs.nixlore.dev>
In-Reply-To: <599880@nixpkgs.nixlore.dev>
References: <599880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599880/commits/785cf1b716635d51117de25eb514880a15c958a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7bc7ad51108474bfde707fd70952c8572eed293)
---
 pkgs/development/beam-modules/livebook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index 858c4b3f7077..da5c4b1fb5f3 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -15,7 +15,7 @@
 
 beamPackages.mixRelease (finalAttrs: {
   pname = "livebook";
-  version = "0.19.11";
+  version = "0.19.12";
 
   buildInputs = [ beamPackages.erlang ];
 
@@ -29,7 +29,7 @@ beamPackages.mixRelease (finalAttrs: {
     owner = "livebook-dev";
     repo = "livebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oaaOQ5IWakcgEMPP2VxoO2Ni5XAWvix5aatAiOKnmcM=";
+    hash = "sha256-GyLimDwl9Sy6IzMoSJTTdzg+VvtWlwLCoqZTmc1fgZc=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
@@ -69,7 +69,7 @@ beamPackages.mixRelease (finalAttrs: {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-GZHyd33GDaWSLLlNSf0zyOyrP4HNyWn5oYiOz0jdqCY=";
+    outputHash = "sha256-cnHaEQl0nI0YXMH0/4tlIYkVoglR+8qruxXZOWiTRnw=";
   };
 
   postPatch = ''
