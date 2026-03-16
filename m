From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] python3Packages.opentelemetry-instrumentation-system-metrics: remove superfluous pythonOlder
Date: Mon, 16 Mar 2026 04:12:23 +0000
Message-ID: <500291.patch.7ab4a7a90adf@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/7ab4a7a90adf6dd4db0032f649c04570b18f7687
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-system-metrics/default.nix    | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
index 3f2ec8350c26..0c6a391b8af1 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage {
   pname = "opentelemetry-instrumentation-system-metrics";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-system-metrics";
 
   build-system = [ hatchling ];
