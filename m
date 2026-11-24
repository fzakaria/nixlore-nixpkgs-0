From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grype: 0.122.0 -> 0.122.1
Date: Tue, 24 Nov 2026 14:37:45 +0000
Message-ID: <592600.patch.c64233a0497b@nixpkgs.nixlore.dev>
In-Reply-To: <592600@nixpkgs.nixlore.dev>
References: <592600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592600/commits/c64233a0497b03e3ff08173f5f4ef8f946e81ed0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/grype/compare/v0.122.0...v0.122.1

Changelog: https://github.com/anchore/grype/releases/tag/v0.122.1
---
 pkgs/by-name/gr/grype/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
index dc2e89b7d04d..a7ad073bf770 100644
--- a/pkgs/by-name/gr/grype/package.nix
+++ b/pkgs/by-name/gr/grype/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grype";
-  version = "0.122.0";
+  version = "0.122.1";
 
   __darwinAllowLocalNetworking = true;
 
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "anchore";
     repo = "grype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Bq281WRGu5Rw9PbnINJWXBYv0I6cCxMjzVXhJsGKNM=";
+    hash = "sha256-0okhnDGxU/WyR68qRbldAq0oDGGXGjQQ2WknUpuEHz4=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
