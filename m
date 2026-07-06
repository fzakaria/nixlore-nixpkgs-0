From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.prometheus-fastapi-instrumenter: sort and categorize arguments
Date: Mon, 06 Jul 2026 07:33:56 +0000
Message-ID: <538898.patch.cd69eabeac7b@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898/commits/cd69eabeac7b05a25eb83b090aa25298b7df8c26
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-fastapi-instrumentator/default.nix  | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
index 06867352d6ec..373adf5bc40d 100644
--- a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
+++ b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
@@ -3,14 +3,20 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  prometheus-client,
+  starlette,
+
+  # tests
   devtools,
   fastapi,
   httpx,
-  poetry-core,
-  prometheus-client,
+  pytestCheckHook,
   requests,
-  starlette,
 }:
 
 buildPythonPackage (finalAttrs: {
