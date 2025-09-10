From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] comfyui: more dependencies
Date: Wed, 10 Sep 2025 17:58:39 +0000
Message-ID: <441841.patch.0df10a662c44@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/0df10a662c44873a290532093563ec38cb462a1c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comfyui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 9d05256108dd..c6386c2923bf 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -60,6 +60,7 @@ python3Packages.buildPythonApplication rec {
       safetensors
       scipy
       sentencepiece
+      simpleeval
       soundfile
       spandrel
       sqlalchemy
