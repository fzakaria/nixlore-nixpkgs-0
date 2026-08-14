From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] home-assistant-custom-lovelace-modules.multiple-entity-row: 4.9.0 -> 4.10.1
Date: Fri, 14 Aug 2026 19:53:37 +0000
Message-ID: <552745.patch.75686aa6f4a3@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/75686aa6f4a315e29983ccbf955f6bd5e4f8d98f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benct/lovelace-multiple-entity-row/compare/v4.9.0...v4.10.1

Changelog: https://github.com/benct/lovelace-multiple-entity-row/blob/v4.10.1/CHANGELOG.md
---
 .../custom-lovelace-modules/multiple-entity-row/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
index bd496ec0f2ea..688982068710 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "multiple-entity-row";
-  version = "4.9.0";
+  version = "4.10.1";
 
   src = fetchFromGitHub {
     owner = "benct";
     repo = "lovelace-multiple-entity-row";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cX45gq30/XFJt1ihLWm2NkOHkG+RquwGcCPv0/bl828=";
+    hash = "sha256-6fZpiqQyya0I8GOw5EHGlkXXZ/j1cuKDXlYu7GQBtWE=";
   };
 
   offlineCache = fetchYarnDeps {
