From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.1.0-rc.5 -> 0.1.0-rc.6
Date: Thu, 12 Mar 2026 13:21:56 +0000
Message-ID: <499259.patch.e85e04f8aec3@nixpkgs.nixlore.dev>
In-Reply-To: <499259@nixpkgs.nixlore.dev>
References: <499259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499259/commits/e85e04f8aec3ebe28a5d45987f52b6890f819558
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elixir-lang/expert/compare/v0.1.0-rc.5...v0.1.0-rc.6

Changelog: https://github.com/elixir-lang/expert/blob/v0.1.0-rc.6/CHANGELOG.md
---
 pkgs/development/beam-modules/expert/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index a04d967638eb..e10ba9ec50a9 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -6,20 +6,20 @@
   fetchMixDeps,
 }:
 let
-  version = "0.1.0-rc.5";
+  version = "0.1.0-rc.6";
 
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "expert";
     tag = "v${version}";
-    hash = "sha256-7e8zi3AFHESXyxTA0/YRmzR4L4tl19L0LHKaEM1l0P4=";
+    hash = "sha256-w3jRpQLbigQVNuuPlyoOHp6wO0gPsgdR0kwHP6Zul6Y=";
   };
 
   engineDeps = fetchMixDeps {
     pname = "mix-deps-expert-engine";
 
     inherit src version;
-    hash = "sha256-PTyPLyo85N0BltX9oIRhHDGKgmNScb10N129wC8o6Q4=";
+    hash = "sha256-2QCaY4TlscRmklPQ897xjjree7N8cLl7O83syfqPmng=";
 
     preConfigure = ''
       cd apps/engine
@@ -33,7 +33,7 @@ mixRelease rec {
   mixFodDeps = fetchMixDeps {
     pname = "mix-deps-${pname}";
     inherit src version;
-    hash = "sha256-T5OSjoglZfQa1lMO2lOZJ7yWoyxf6m33rKGuy4zq2AE=";
+    hash = "sha256-Rx5O77UEIDKcCz967h/8z1MAdaw0syzvLG5JOSaqgLE=";
 
     preConfigure = ''
       cd apps/expert
