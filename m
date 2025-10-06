From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prefect: 3.4.5 -> 3.4.24
Date: Mon, 06 Oct 2025 07:27:21 +0000
Message-ID: <449048.patch.47482f3ed167@nixpkgs.nixlore.dev>
In-Reply-To: <449048@nixpkgs.nixlore.dev>
References: <449048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449048/commits/47482f3ed1672492b764338362dcc07bac435533
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prefect/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index 93016880f11f..18a6ca071b44 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -69,6 +69,7 @@ python3Packages.buildPythonApplication rec {
       packaging
       pathspec
       pendulum
+      pluggy
       prometheus-client
       pydantic
       pydantic-core
@@ -90,6 +91,7 @@ python3Packages.buildPythonApplication rec {
       websockets
       whenever
       uv
+      semver
     ]
     ++ sqlalchemy.optional-dependencies.asyncio
     ++ httpx.optional-dependencies.http2
@@ -197,7 +199,10 @@ python3Packages.buildPythonApplication rec {
     description = "Workflow orchestration framework for building resilient data pipelines in Python";
     homepage = "https://github.com/PrefectHQ/prefect";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ happysalada ];
+    maintainers = with lib.maintainers; [
+      happysalada
+      mrmebelman
+    ];
     mainProgram = "prefect";
   };
 }
