From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 3.0.4 -> 3.0.5
Date: Mon, 03 Aug 2026 12:11:43 +0000
Message-ID: <548799.patch.50903a894106@nixpkgs.nixlore.dev>
In-Reply-To: <548799@nixpkgs.nixlore.dev>
References: <548799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548799/commits/50903a8941063fd9da5fb0d722e9c8937ec6b6a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.0.4...v3.0.5

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.0.5
---
 pkgs/by-name/pa/paperless-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 5df7e7e5a3ea..ddf82a520104 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -70,14 +70,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.0.4";
+  version = "3.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3gQtrafqr0avRkFCIlvu7apk2NUNVOFxkdhFEUSCz9I=";
+    hash = "sha256-ByITplmCoZNt38gZXDc2DPlo5B+bjDpxsfby0TbWB5M=";
   };
 
   postPatch = ''
