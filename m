From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] home-assistant-custom-lovelace-modules.multiple-entity-row: 4.7.1 -> 4.9.0
Date: Wed, 05 Aug 2026 17:38:40 +0000
Message-ID: <549606.patch.9f7a64d3380d@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/9f7a64d3380dd35c27d0cdec83bde11b5f8d0627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benct/lovelace-multiple-entity-row/compare/v4.7.1...v4.9.0

Changelog: https://github.com/benct/lovelace-multiple-entity-row/blob/v4.9.0/CHANGELOG.md
---
 .../custom-lovelace-modules/multiple-entity-row/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
index 53ffd22b3c24..bd496ec0f2ea 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "multiple-entity-row";
-  version = "4.7.1";
+  version = "4.9.0";
 
   src = fetchFromGitHub {
     owner = "benct";
     repo = "lovelace-multiple-entity-row";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tl/XXwIarWFyQUloMEBvIRRrqwPEQxIj0eyQqN1fGU8=";
+    hash = "sha256-cX45gq30/XFJt1ihLWm2NkOHkG+RquwGcCPv0/bl828=";
   };
 
   offlineCache = fetchYarnDeps {
