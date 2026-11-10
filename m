From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_exporter: 1.5.0 -> 1.6.0
Date: Tue, 10 Nov 2026 10:28:45 +0000
Message-ID: <586035.patch.565d8b193d45@nixpkgs.nixlore.dev>
In-Reply-To: <586035@nixpkgs.nixlore.dev>
References: <586035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586035/commits/565d8b193d45f91aced241e7d72e38eadda4f4b3
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgsty/pg_exporter/compare/v1.5.0...v1.6.0

Changelog: https://github.com/pgsty/pg_exporter/releases/tag/v1.6.0
---
 pkgs/by-name/pg/pg_exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pg_exporter/package.nix b/pkgs/by-name/pg/pg_exporter/package.nix
index 4661c5729141..44331f83e2bd 100644
--- a/pkgs/by-name/pg/pg_exporter/package.nix
+++ b/pkgs/by-name/pg/pg_exporter/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "pg_exporter";
-  version = "1.5.0";
+  version = "1.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "pg_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/FhxDOfHEwwVpdMhNPdFqIwXnebMat10PGOCB+rVZno=";
+    hash = "sha256-6j8plIpBOXCb0oNSC6qyKLxtB38nlxQ4K6GzXY9APJk=";
   };
 
-  vendorHash = "sha256-LbIsUfxU04Qawsxoh4K1GgYHAL0BVzSPXtqSaNFfgdY=";
+  vendorHash = "sha256-sncGKHs+p+btdJd8CU3q3hn4FNhMIioJxzh/O6JG3A4=";
 
   env.CGO_ENABLED = 0;
 
