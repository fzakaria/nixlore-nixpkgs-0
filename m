From: "M-Schwab" <matthewschwab256@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: 0.4.1 -> 0.5.0
Date: Wed, 23 Sep 2026 23:29:17 +0000
Message-ID: <566353.patch.ba13388537bb@nixpkgs.nixlore.dev>
In-Reply-To: <566353@nixpkgs.nixlore.dev>
References: <566353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566353/commits/ba13388537bb903bb65778f18b7f605beef3c5bc
X-GitHub-Login: M-Schwab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ggml-org/llama.cpp/releases/tag/v0.5.0

Assisted-by: opencode + Qwen3.8-Flash-Next
---
 pkgs/by-name/ll/llama-cpp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index ad84ff62aee6..5e08728d5c92 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -48,8 +48,8 @@
 let
   # Upstream reads these from git, which the release tarball does not ship.
   # They are purely informational: `llama-server --version`, `/props`, and the web UI.
-  buildNumber = "10964";
-  buildCommit = "b29c606";
+  buildNumber = "11146";
+  buildCommit = "7fe450e";
 
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
@@ -87,7 +87,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "0.4.1";
+  version = "0.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qu/K1RdJMzOxWr+qnHorpMB4650uctBHW/Og+4oDVLM=";
+    hash = "sha256-MtSVt0qM8I0MeMzVxT7+nVkhQ7ysMS4/kbk/DxzTI2A=";
   };
 
   patches = [ ];
