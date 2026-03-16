From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] python3Packages.opentelemetry-instrumentation-sqlite3: remove superfluous pythonOlder
Date: Mon, 16 Mar 2026 04:12:22 +0000
Message-ID: <500291.patch.0fd0fe1f9793@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291/commits/0fd0fe1f9793ce3199252bb078a6143e7a1c8c41
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-sqlite3/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
index 5e4901083006..d4513da1f0e4 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
@@ -1,6 +1,5 @@
 {
   buildPythonPackage,
-  pythonOlder,
   hatchling,
   opentelemetry-instrumentation,
   opentelemetry-instrumentation-dbapi,
@@ -13,8 +12,6 @@ buildPythonPackage {
   pname = "opentelemetry-instrumentation-sqlite3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlite3";
 
   build-system = [ hatchling ];
