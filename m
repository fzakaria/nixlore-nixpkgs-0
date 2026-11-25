From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: 0.19.10 -> 0.19.11
Date: Wed, 25 Nov 2026 14:15:20 +0000
Message-ID: <593091.patch.381933c7ce07@nixpkgs.nixlore.dev>
In-Reply-To: <593091@nixpkgs.nixlore.dev>
References: <593091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593091/commits/381933c7ce078900f8860ed554553c15c824680f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 242ff0c68aea5dbacc829d3f1ab0d90701884a8c)
---
 pkgs/development/beam-modules/livebook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index a30ca12ecd2a..858c4b3f7077 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -15,7 +15,7 @@
 
 beamPackages.mixRelease (finalAttrs: {
   pname = "livebook";
-  version = "0.19.10";
+  version = "0.19.11";
 
   buildInputs = [ beamPackages.erlang ];
 
@@ -29,7 +29,7 @@ beamPackages.mixRelease (finalAttrs: {
     owner = "livebook-dev";
     repo = "livebook";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-05h6LgVDXdWlxuJdLiKSYiY345qWyj4cLN0apU7Vbh0=";
+    hash = "sha256-oaaOQ5IWakcgEMPP2VxoO2Ni5XAWvix5aatAiOKnmcM=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
@@ -69,7 +69,7 @@ beamPackages.mixRelease (finalAttrs: {
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-EQ4Yzs82wJEaDHoC/LExqTe36VQ4OjtdleKe6WM1aFw=";
+    outputHash = "sha256-GZHyd33GDaWSLLlNSf0zyOyrP4HNyWn5oYiOz0jdqCY=";
   };
 
   postPatch = ''
