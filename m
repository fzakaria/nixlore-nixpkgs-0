From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: 1.1308.3 -> 1.1308.4
Date: Thu, 12 Nov 2026 22:23:04 +0000
Message-ID: <587403.patch.1c1a04a0fa54@nixpkgs.nixlore.dev>
In-Reply-To: <587403@nixpkgs.nixlore.dev>
References: <587403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587403/commits/1c1a04a0fa545925d851d8371b49b450724816dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snyk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index c848b7678d48..6e68e6f75d14 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -10,13 +10,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "snyk";
-  version = "1.1308.3";
+  version = "1.1308.4";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bj0WZEO5gIbIU/IQqaXO65p3hlQP4VHLK/FM0zAweMg=";
+    hash = "sha256-117/peuGN5mYWBwSF9yIZpJ1QrVQjDXI4oRsq9H5voo=";
 
     # TODO: Remove once https://github.com/snyk/cli/pull/6924 is released.
     postFetch = ''
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-B8Ae+WK59Ysw3uqhP7CcZpByQhMVRkF1rSoLwUzzcEg=";
+  npmDepsHash = "sha256-yytgQlbDXJQu4QqV46ESk1JI5B5QFEsqUcE2WmW22XM=";
 
   nodejs = nodejs_24;
 
