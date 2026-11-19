From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.2.3 -> 0.2.4
Date: Thu, 19 Nov 2026 18:18:20 +0000
Message-ID: <590549.patch.174f6a2c40eb@nixpkgs.nixlore.dev>
In-Reply-To: <590549@nixpkgs.nixlore.dev>
References: <590549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590549/commits/174f6a2c40ebd442dd068ab68776ca45fd2a61ba
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expert-lsp/expert/blob/v0.2.4/CHANGELOG.md
---
 pkgs/development/beam-modules/expert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index 61c6c894b227..39074d2adebe 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -9,13 +9,13 @@
 
 mixRelease (finalAttrs: {
   pname = "expert";
-  version = "0.2.3";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5vdVEdL3/ZPIjdhSsm/ZXHYOxglb2V+uNT9LzJntR/Q=";
+    hash = "sha256-AV1s6RhG54D4Juij7uRa/zeGgoa2t0MdaA73hrkL2QE=";
   };
 
   mixFodDeps = fetchMixDeps {
