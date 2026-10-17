From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/49] immich-machine-learning: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:58 +0000
Message-ID: <575230.patch.f477e030139a@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/f477e030139a85559872fe2d3422b32027464e6e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 2536cd3d6455..acecb8bbb6f9 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -16,8 +16,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   src = "${immich.src}/machine-learning";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   pythonRelaxDeps = [
     "onnx"
   ];
