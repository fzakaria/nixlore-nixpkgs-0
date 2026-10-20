From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-borgmatic-exporter: 0.5.0 -> 0.6.1
Date: Tue, 20 Oct 2026 11:05:13 +0000
Message-ID: <576341.patch.d3eedbfb9554@nixpkgs.nixlore.dev>
In-Reply-To: <576341@nixpkgs.nixlore.dev>
References: <576341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576341/commits/d3eedbfb9554f240935917822a826e5322128074
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index 6c5a0f00306d..2b51b2e2d64b 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finallAttrs: {
   pname = "prometheus-borgmatic-exporter";
-  version = "0.5.0";
+  version = "0.6.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finallAttrs: {
     owner = "maxim-mityutko";
     repo = "borgmatic-exporter";
     tag = "v${finallAttrs.version}";
-    hash = "sha256-pa1f31jrfDzUB3+xexJUwG0byiFszj/zEt+dIwlEv0o=";
+    hash = "sha256-yeP/E3u0LUrqI5DmXbsai/kcrH6DS5A92J4tPNlvtUA=";
   };
 
   pythonRelaxDeps = [ "prometheus-client" ];
