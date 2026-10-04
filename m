From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sherpa-onnx: add ryan4yin as maintainer
Date: Sun, 04 Oct 2026 10:13:30 +0000
Message-ID: <570113.patch.a05932410f1d@nixpkgs.nixlore.dev>
In-Reply-To: <570113@nixpkgs.nixlore.dev>
References: <570113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570113/commits/a05932410f1df535dd3b808464bc2df196e515ca
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sh/sherpa-onnx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
index 9a433e8c8fa5..dca64efa899a 100644
--- a/pkgs/by-name/sh/sherpa-onnx/package.nix
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -254,7 +254,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/k2-fsa/sherpa-onnx/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ jaredmontoya ];
+    maintainers = with lib.maintainers; [
+      jaredmontoya
+      ryan4yin
+    ];
     mainProgram = "sherpa-onnx";
   };
 })
