From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_exporter: 1.6.0 -> 1.6.1
Date: Sun, 29 Nov 2026 23:31:11 +0000
Message-ID: <595294.patch.a3781c87d09b@nixpkgs.nixlore.dev>
In-Reply-To: <595294@nixpkgs.nixlore.dev>
References: <595294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595294/commits/a3781c87d09b9fdcd7f2db2401336d10b23a227b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2281f8619ba61ccad73c2a99db852c737904404)
---
 pkgs/by-name/pg/pg_exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pg_exporter/package.nix b/pkgs/by-name/pg/pg_exporter/package.nix
index 44331f83e2bd..369dbe47e3df 100644
--- a/pkgs/by-name/pg/pg_exporter/package.nix
+++ b/pkgs/by-name/pg/pg_exporter/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "pg_exporter";
-  version = "1.6.0";
+  version = "1.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "pg_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6j8plIpBOXCb0oNSC6qyKLxtB38nlxQ4K6GzXY9APJk=";
+    hash = "sha256-yd0KYKGzp0A+KKMKK6k8O3wIIhgyyVjGzX9CZE31P+w=";
   };
 
-  vendorHash = "sha256-sncGKHs+p+btdJd8CU3q3hn4FNhMIioJxzh/O6JG3A4=";
+  vendorHash = "sha256-FM9B5Dq98TmDbt7UbWWK55DphLdw+hcMIb1QFPGN5kg=";
 
   env.CGO_ENABLED = 0;
 
