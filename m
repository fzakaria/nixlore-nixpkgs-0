From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: 1.1308.4 -> 1.1309.0
Date: Wed, 25 Nov 2026 08:35:38 +0000
Message-ID: <592930.patch.3cf2dd1780ad@nixpkgs.nixlore.dev>
In-Reply-To: <592930@nixpkgs.nixlore.dev>
References: <592930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592930/commits/3cf2dd1780ad322759a02c0095919999ae774930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snyk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 196c42878fcd..9df3e4140a25 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -12,13 +12,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "snyk";
-  version = "1.1308.4";
+  version = "1.1309.0";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-117/peuGN5mYWBwSF9yIZpJ1QrVQjDXI4oRsq9H5voo=";
+    hash = "sha256-4lsf6JZj+HoBZ5JlZPrIUvjJ2sa01hxS2fCwtGat79g=";
 
     # TODO: Remove once https://github.com/snyk/cli/pull/6924 is released.
     postFetch = ''
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-yytgQlbDXJQu4QqV46ESk1JI5B5QFEsqUcE2WmW22XM=";
+  npmDepsHash = "sha256-6mUScBliM4Srt/qLAOgMu4Lr6TvN9/ybQRSRxFZap1o=";
 
   nodejs = nodejs_24;
 
