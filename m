From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] beamPackages.expert: 0.2.4 -> 0.2.6
Date: Thu, 10 Dec 2026 17:36:32 +0000
Message-ID: <600436.patch.4490943bf985@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/4490943bf985c4aa94b72d1cc84c29b7b1ab7b80
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/expert-lsp/expert/compare/v0.2.4...v0.2.6

Changelog: https://github.com/expert-lsp/expert/blob/v0.2.6/CHANGELOG.md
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
