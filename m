From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] python3Packages.opentelemetry-instrumentation-sqlite3: fix meta.description
Date: Mon, 16 Mar 2026 04:12:25 +0000
Message-ID: <500291.patch.434598158f25@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/434598158f2505adf1d93d91dbb219edb0c21361
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-sqlite3/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
index d4513da1f0e4..5fdbdb75e7cf 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage {
 
   meta = opentelemetry-instrumentation.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-sqlite3";
-    description = "OpenTelemetry Instrumentation for Django";
+    description = "OpenTelemetry SQLite3 instrumentation";
   };
 }
