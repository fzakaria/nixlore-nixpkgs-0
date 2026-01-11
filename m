From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.flowsint-core: relax dependencies
Date: Sun, 11 Jan 2026 21:54:59 +0000
Message-ID: <479162.patch.366e449f58be@nixpkgs.nixlore.dev>
In-Reply-To: <479162@nixpkgs.nixlore.dev>
References: <479162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479162/commits/366e449f58bedfe7e7eea6a45af2f073f417a65b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flowsint-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flowsint-core/default.nix b/pkgs/development/python-modules/flowsint-core/default.nix
index f86fa2e9546f..04f36e270dae 100644
--- a/pkgs/development/python-modules/flowsint-core/default.nix
+++ b/pkgs/development/python-modules/flowsint-core/default.nix
@@ -41,10 +41,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "alembic"
+    "asyncpg"
     "bcrypt"
     "cryptography"
     "neo4j"
     "networkx"
+    "pytest"
+    "python-multipart"
     "redis"
     "sse-starlette"
   ];
