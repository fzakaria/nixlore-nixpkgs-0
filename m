From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-desktop: 0.15.0 -> 0.16.0
Date: Mon, 14 Sep 2026 14:33:21 +0000
Message-ID: <563237.patch.5385ec353ad4@nixpkgs.nixlore.dev>
In-Reply-To: <563237@nixpkgs.nixlore.dev>
References: <563237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563237/commits/5385ec353ad4bfb72c5e17611d24ab62fa2537ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/tree/CHANGELOG.md
(cherry picked from commit dae0cb871a2caedbd49c16fa696a8e27ba91066f)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index b10fed53e593..a447deb6a63d 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -26,13 +26,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4D5UCArafTzTQpDZNQRuqswh3ury";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-L5QfFvswU/iPgObhh09/SAlMRy5w+Qs1kXDGpY31wjA=";
+    hash = "sha256-Hv8E+Y0ktVthndyAnNXKyV9JZov8FoL5dMB+mwsYZJo=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git_head
@@ -53,10 +53,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-4gRc/nNrOEi7PU+5bSsR22z3f55cINebSrlFQ1NGTfk=";
+    hash = "sha256-itRxXkyj28FxGbfqvA1D6buB/7xvbURNiu51YJK57C0=";
   };
 
-  cargoHash = "sha256-DZM1YX3lzCvKGtrSxxeJkinR91HFWe5SpdqQ+oP1Hgc=";
+  cargoHash = "sha256-0DvCmdabjaHNixHfUBkwtSrOA9LwgHLKJAkfmS+v014=";
 
   twemojiAssets = fetchFromGitHub {
     owner = "twitter";
