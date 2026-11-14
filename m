From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webanalyze: 0.4.5 -> 0.4.6
Date: Sat, 14 Nov 2026 10:54:22 +0000
Message-ID: <588073.patch.415324727114@nixpkgs.nixlore.dev>
In-Reply-To: <588073@nixpkgs.nixlore.dev>
References: <588073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588073/commits/41532472711496aa40683f920c1fec6eb385ed59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rverton/webanalyze/compare/v0.4.5...v0.4.6

Changelog: https://github.com/rverton/webanalyze/releases/tag/v0.4.6
---
 pkgs/by-name/we/webanalyze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webanalyze/package.nix b/pkgs/by-name/we/webanalyze/package.nix
index 8582426ac7f3..59022a159af5 100644
--- a/pkgs/by-name/we/webanalyze/package.nix
+++ b/pkgs/by-name/we/webanalyze/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "webanalyze";
-  version = "0.4.5";
+  version = "0.4.6";
 
   src = fetchFromGitHub {
     owner = "rverton";
     repo = "webanalyze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7o052R7G207BgdR0rRPm6ox4qrkxRJjEmqvXTO+PQAc=";
+    hash = "sha256-XJ3GFJ+Y0PzbW91fz50AFePlrKpIarovm20/bpD8JPg=";
   };
 
-  vendorHash = "sha256-GesrxrPUMvMFrVPg1t+ArMfbkNUu7CHGmk1423IFnCY=";
+  vendorHash = "sha256-3ibtsP4rsG3+i1JTNtiQlaL146Q+wxGQfWgZDroibSw=";
 
   meta = {
     description = "Tool to uncover technologies used on websites";
