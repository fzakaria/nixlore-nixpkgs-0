From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] beamPackages.expert: 0.1.0-rc.6 -> 0.1.0
Date: Mon, 30 Mar 2026 16:35:01 +0000
Message-ID: <505045.patch.ccaf608f819e@nixpkgs.nixlore.dev>
In-Reply-To: <505045@nixpkgs.nixlore.dev>
References: <505045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505045/commits/ccaf608f819eb02ec29c128f2b74c45f8ec090b8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elixir-lang/expert/compare/v0.1.0-rc.6...v0.1.0

Changelog: https://github.com/elixir-lang/expert/blob/v0.1.0/CHANGELOG.md
(cherry picked from commit c56295d5524609b7ccd20fe5fa69e55d0d7bb738)
---
 pkgs/development/beam-modules/expert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index e10ba9ec50a9..a656cb55203e 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -6,13 +6,13 @@
   fetchMixDeps,
 }:
 let
-  version = "0.1.0-rc.6";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "expert";
     tag = "v${version}";
-    hash = "sha256-w3jRpQLbigQVNuuPlyoOHp6wO0gPsgdR0kwHP6Zul6Y=";
+    hash = "sha256-r/SovUjU12ENT6OqbYuGK7XAmoxchUgiHTswlON/WeI=";
   };
 
   engineDeps = fetchMixDeps {
