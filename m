From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocomelit: 2.0.7 -> 3.0.0
Date: Thu, 17 Sep 2026 16:21:36 +0000
Message-ID: <564276.patch.1613b804ba40@nixpkgs.nixlore.dev>
In-Reply-To: <564276@nixpkgs.nixlore.dev>
References: <564276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564276/commits/1613b804ba4047f9d233e2337e2c6c8a6c54d1f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
