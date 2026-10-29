From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] immich-machine-learning: relax pillow dependency
Date: Thu, 29 Oct 2026 06:09:01 +0000
Message-ID: <580394.patch.d69ad2d8f370@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/d69ad2d8f37098923209a4d90dcaf758cedb4b2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 1dfa6bfbbb42..84f13f31180c 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -26,6 +26,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "onnx"
+    "pillow"
   ];
 
   build-system = with python.pkgs; [
