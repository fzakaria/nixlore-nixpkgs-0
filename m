From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ad-miner: 1.8.1 -> 1.9.0
Date: Sat, 14 Nov 2026 14:44:01 +0000
Message-ID: <588210.patch.172e7f49e7ba@nixpkgs.nixlore.dev>
In-Reply-To: <588210@nixpkgs.nixlore.dev>
References: <588210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588210/commits/172e7f49e7baca5c0985bdb2b1f49b8eeb16eda8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AD-Security/AD_Miner/blob/v1.9.0/CHANGELOG.md
---
 pkgs/by-name/ad/ad-miner/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/ad-miner/package.nix b/pkgs/by-name/ad/ad-miner/package.nix
index 6da0013935f9..54cdcf4e11b8 100644
--- a/pkgs/by-name/ad/ad-miner/package.nix
+++ b/pkgs/by-name/ad/ad-miner/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ad-miner";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AD-Security";
     repo = "AD_Miner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iI7jiENPYCIVJnIG/M4ft4dkR2Ja21gzR+ISeyZvUEo=";
+    hash = "sha256-OCNwX72LgFRXdz2DrM64kHSfHtQchk5MAzQRyUZTV+w=";
   };
 
   # All requirements are pinned
@@ -25,6 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     neo4j
     numpy
     pytz
+    requests
     tqdm
   ];
 
