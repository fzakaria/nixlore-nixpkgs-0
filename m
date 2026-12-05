From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: 1.1309.0 -> 1.1309.1
Date: Sat, 05 Dec 2026 04:34:37 +0000
Message-ID: <597798.patch.698fff4ee57f@nixpkgs.nixlore.dev>
In-Reply-To: <597798@nixpkgs.nixlore.dev>
References: <597798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597798/commits/698fff4ee57f4a664a8b0d141a2e1b68bc7c86c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snyk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 9df3e4140a25..81d4fe253d1c 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -12,13 +12,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "snyk";
-  version = "1.1309.0";
+  version = "1.1309.1";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4lsf6JZj+HoBZ5JlZPrIUvjJ2sa01hxS2fCwtGat79g=";
+    hash = "sha256-sWjTxATKNI30h4vbHOZ/aCaOaFxmmYG2tup9hMfqG/s=";
 
     # TODO: Remove once https://github.com/snyk/cli/pull/6924 is released.
     postFetch = ''
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-6mUScBliM4Srt/qLAOgMu4Lr6TvN9/ybQRSRxFZap1o=";
+  npmDepsHash = "sha256-zTbYT/Xki/q7I4R1mFFd7O3HKc7N/vUdb2SR1LntHnE=";
 
   nodejs = nodejs_24;
 
