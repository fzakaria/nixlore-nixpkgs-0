From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.2.4 -> 0.2.6
Date: Thu, 10 Dec 2026 17:21:19 +0000
Message-ID: <600428.patch.7f599e366404@nixpkgs.nixlore.dev>
In-Reply-To: <600428@nixpkgs.nixlore.dev>
References: <600428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600428/commits/7f599e36640470de8d6236d487155421cb658e85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/expert-lsp/expert/compare/v0.2.4...v0.2.6

Changelog: https://github.com/expert-lsp/expert/blob/v0.2.6/CHANGELOG.md
(cherry picked from commit 971b99b3dee770f56956a5744810dd09ba2bf85c)
---
 pkgs/development/beam-modules/expert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index 39074d2adebe..8cf09d3df5d6 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -9,13 +9,13 @@
 
 mixRelease (finalAttrs: {
   pname = "expert";
-  version = "0.2.4";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AV1s6RhG54D4Juij7uRa/zeGgoa2t0MdaA73hrkL2QE=";
+    hash = "sha256-HyHixGRbaQOAKB+/gUTNl40Y3Zs2kyXI6fgP3KFLX4A=";
   };
 
   mixFodDeps = fetchMixDeps {
