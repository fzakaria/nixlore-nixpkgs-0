From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 2.6.0 -> 2.7.0
Date: Fri, 06 Nov 2026 18:30:41 +0000
Message-ID: <584118.patch.a39ae5aca1d8@nixpkgs.nixlore.dev>
In-Reply-To: <584118@nixpkgs.nixlore.dev>
References: <584118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584118/commits/a39ae5aca1d8a3406e4446f93f61c96642e2b547
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hexpm/hex/compare/v2.6.0...v2.7.0

Changelog: https://github.com/hexpm/hex/releases/tag/v2.7.0
---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 2fb54f806506..1a467dafc2e3 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -7,13 +7,13 @@
 
 buildMix (finalAttrs: {
   name = "hex";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "hexpm";
     repo = "hex";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-13WsOshHhGK+Df/Lr6GqaOFvttcLrk7cbTS1NsQXMvY=";
+    hash = "sha256-6KZCiU+Loypar3z/Iy5A1FDxuvtqlXUKtC7Iy54wUTU=";
   };
 
   # Hex must bootstrap without depending on itself.
