From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] immich-machine-learning: relax huggingface-hub dependency
Date: Thu, 01 Oct 2026 08:54:55 +0000
Message-ID: <568954.patch.f8d575fa2e56@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/f8d575fa2e5686ed9704c48c7f1068baf0d279ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index dec5d9b09663..59017d460784 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -27,6 +27,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
+    "huggingface-hub"
     "onnx"
   ];
 
