From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sigma-cli: update import
Date: Sat, 01 Aug 2026 17:15:57 +0000
Message-ID: <548137.patch.c046b25377e7@nixpkgs.nixlore.dev>
In-Reply-To: <548137@nixpkgs.nixlore.dev>
References: <548137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548137/commits/c046b25377e75d22b9dae1282b08fd478c4487aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigma-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sigma-cli/package.nix b/pkgs/by-name/si/sigma-cli/package.nix
index 077e419ba548..5787a04e6e17 100644
--- a/pkgs/by-name/si/sigma-cli/package.nix
+++ b/pkgs/by-name/si/sigma-cli/package.nix
@@ -26,13 +26,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     colorama
     prettytable
     pysigma
+    pysigma-backend-crowdstrike
     pysigma-backend-elasticsearch
     pysigma-backend-insightidr
+    pysigma-backend-loki
     pysigma-backend-opensearch
     pysigma-backend-qradar
     pysigma-backend-splunk
-    pysigma-backend-loki
-    pysigma-pipeline-crowdstrike
     pysigma-pipeline-sysmon
     pysigma-pipeline-windows
   ];
