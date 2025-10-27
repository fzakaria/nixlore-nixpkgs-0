From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moor: 2.6.1 -> 2.7.1
Date: Mon, 27 Oct 2025 08:45:38 +0000
Message-ID: <456135.patch.2e888e26dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <456135@nixpkgs.nixlore.dev>
References: <456135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456135/commits/2e888e26dd9e05a38c3ca975035c3aecddb243c2
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/walles/moor/compare/v2.6.1...v2.7.1
Changelog: https://github.com/walles/moor/releases/tag/v2.7.1
---
 pkgs/by-name/mo/moor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 15300c423454..292b5fb6b05b 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "moor";
-  version = "2.6.1";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "moor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5MiTxspdNTFfLnif5C3gcQ0suxRrjerlZl2+kPAjiBM=";
+    hash = "sha256-Q3e3Sd71vIQOHiNrb6Js1fRoJFQkn6aq3iB3xSBdPEE=";
   };
 
   vendorHash = "sha256-ve8QT2dIUZGTFYESt9vIllGTan22ciZr8SQzfqtqQfw=";
