From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.1.7 -> 0.1.8
Date: Mon, 27 Jul 2026 16:29:44 +0000
Message-ID: <546354.patch.29d57cd97539@nixpkgs.nixlore.dev>
In-Reply-To: <546354@nixpkgs.nixlore.dev>
References: <546354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546354/commits/29d57cd97539701d5323ded17fbe4e66e6716be4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expert-lsp/expert/blob/v0.1.1/CHANGELOG.md
---
 pkgs/development/beam-modules/expert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index fbedbc825e0a..b39705cb7ede 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -11,13 +11,13 @@
   writeShellApplication,
 }:
 let
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
     tag = "v${version}";
-    hash = "sha256-f7ygwpc3S/n+1LvqNO4D6z5Wl4VaoS/IAldeHUndK/4=";
+    hash = "sha256-2dZ3ve1ksdI1atjA6mxipwPYOr0yEZeKWhteSfMeL48=";
   };
 
   engineDeps = fetchMixDeps {
