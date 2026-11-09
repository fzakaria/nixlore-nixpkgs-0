From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 4.4.2 -> 4.4.3
Date: Mon, 09 Nov 2026 19:02:57 +0000
Message-ID: <585642.patch.f0b5f9c81bbd@nixpkgs.nixlore.dev>
In-Reply-To: <585642@nixpkgs.nixlore.dev>
References: <585642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585642/commits/f0b5f9c81bbd444531b898639f0fd820d3b147c4
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/ravachol/kew/releases/tag/v4.4.3
Diff: https://codeberg.org/ravachol/kew/compare/v4.4.2...v4.4.3
---
 pkgs/by-name/ke/kew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index 79cfe1f63c51..98b6c73b5f6d 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R0tsBPmAotX19gV2EwIOA3UBh/To3w4YL25bkA2ptYo=";
+    hash = "sha256-7lVbgr5nN2TcrB6Sj1swj1fdKwB2g5TXOBNDb+pcisw=";
   };
 
   postPatch = ''
