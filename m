From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.aiocomelit: 2.0.7 -> 3.0.0
Date: Wed, 07 Oct 2026 16:29:09 +0000
Message-ID: <571402.patch.18b5abd32ad3@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/18b5abd32ad3878d916ec9e09e619989c68259d9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chemelli74/aiocomelit/blob/v3.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiocomelit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocomelit/default.nix b/pkgs/development/python-modules/aiocomelit/default.nix
index af9957be5a5d..f10cfccc5124 100644
--- a/pkgs/development/python-modules/aiocomelit/default.nix
+++ b/pkgs/development/python-modules/aiocomelit/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocomelit";
-  version = "2.0.7";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiocomelit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T48aRtuF9eNrW5L97CGkjc2PCdRzbuGCvhdWCuqe7yk=";
+    hash = "sha256-Kv7ogAH5lT4XhYS595JdOL2JexIdA+6nrsP5wvWbxvA=";
   };
 
   build-system = [ setuptools ];
