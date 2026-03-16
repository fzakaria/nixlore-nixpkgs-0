From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] python3Packages.opentelemetry-instrumentation-system-metrics: fix meta.description
Date: Mon, 16 Mar 2026 04:12:24 +0000
Message-ID: <500291.patch.ee52241de208@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/ee52241de20800ac85cf62d53cf8d45aec97c86d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-system-metrics/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
index 0c6a391b8af1..1dbb8482f801 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
@@ -33,6 +33,6 @@ buildPythonPackage {
 
   meta = opentelemetry-instrumentation.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-system-metrics";
-    description = "OpenTelemetry Instrumentation for Django";
+    description = "OpenTelemetry System Metrics Instrumentation";
   };
 }
