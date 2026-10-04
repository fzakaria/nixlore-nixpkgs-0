From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jiratui: fix build (relax textual-image)
Date: Sun, 04 Oct 2026 20:36:39 +0000
Message-ID: <570272.patch.6d0427cd5439@nixpkgs.nixlore.dev>
In-Reply-To: <570272@nixpkgs.nixlore.dev>
References: <570272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570272/commits/6d0427cd54399566111a17272a4b683d2afaffbd
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index c13b36c983ac..3ffd4d3d911e 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -54,6 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "puremagic"
     "pydantic-settings"
     "python-json-logger"
+    "textual-image"
   ];
 
   pythonImportsCheck = [
