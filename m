From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] comfyui: add back comfy-kitchen
Date: Wed, 10 Sep 2025 17:58:40 +0000
Message-ID: <441841.patch.a8d1b4e48081@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/a8d1b4e4808192472fbb8552b559f7d8b7098996
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index c6386c2923bf..2c6fafc5f3e9 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -43,6 +43,7 @@ python3Packages.buildPythonApplication rec {
       alembic
       av
       comfy-aimdo
+      comfy-kitchen
       comfyui-embedded-docs
       comfyui-frontend-package
       comfyui-workflow-templates
@@ -73,7 +74,6 @@ python3Packages.buildPythonApplication rec {
       transformers
       yarl
     ]
-    ++ lib.optional cudaSupport comfy-kitchen
     ++ additionalDependencies;
 
   installPhase = ''
