From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/39] comfyui: more deps
Date: Wed, 10 Sep 2025 17:58:33 +0000
Message-ID: <441841.patch.52ee5ced8b53@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/52ee5ced8b5396e512f2cfd096ed6ff2d4c02390
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 416a0b84d11a..c788dbbd2de5 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -43,13 +43,16 @@ python3Packages.buildPythonApplication rec {
     comfyui-frontend-package
     comfyui-workflow-templates
     einops
+    glfw
     kornia
     numpy
     pillow
     psutil
     pydantic
     pydantic-settings
+    pyopengl
     pyyaml
+    requests
     safetensors
     scipy
     sentencepiece
