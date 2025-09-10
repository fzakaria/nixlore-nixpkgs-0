From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/39] comfyui: new deps
Date: Wed, 10 Sep 2025 17:58:32 +0000
Message-ID: <441841.patch.dae3bf8b9f11@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/dae3bf8b9f11610c0749e1abf54bd61e79f65f7e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 8322222f9283..416a0b84d11a 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -37,6 +37,8 @@ python3Packages.buildPythonApplication rec {
     aiohttp
     alembic
     av
+    comfy-aimdo
+    comfy-kitchen
     comfyui-embedded-docs
     comfyui-frontend-package
     comfyui-workflow-templates
