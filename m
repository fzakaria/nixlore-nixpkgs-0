From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2026.9.0 -> 2026.9.1
Date: Tue, 10 Nov 2026 17:19:16 +0000
Message-ID: <586265.patch.931ad156436b@nixpkgs.nixlore.dev>
In-Reply-To: <586265@nixpkgs.nixlore.dev>
References: <586265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586265/commits/931ad156436bff49f7a5ecaaadbc064dc5e0df40
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix/compare/v2026.9.0...v2026.9.1
https://github.com/advisories/GHSA-p3m5-qw33-fgwv

Fixes: CVE-2026-125744
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index eea3e7a2b627..fbbbe23d1c2d 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.9.0";
+  version = "2026.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnCZbfGjp9aRrRld68KSqhawys0mynrNRdjfQPJ+iZA=";
+    hash = "sha256-v2g8Amp3CDqSRTRMGxBv8xmJQ4Jo+VklR5Xld6NlmRA=";
   };
 
   patches = [
