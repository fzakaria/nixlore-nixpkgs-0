From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashmq: 1.27.2 -> 1.27.3
Date: Sat, 17 Oct 2026 15:44:22 +0000
Message-ID: <575307.patch.58860476e9a1@nixpkgs.nixlore.dev>
In-Reply-To: <575307@nixpkgs.nixlore.dev>
References: <575307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575307/commits/58860476e9a17357c56b5f13b9ca832da300c647
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashmq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashmq/package.nix b/pkgs/by-name/fl/flashmq/package.nix
index 183c0448292d..dd25eee10968 100644
--- a/pkgs/by-name/fl/flashmq/package.nix
+++ b/pkgs/by-name/fl/flashmq/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flashmq";
-  version = "1.27.2";
+  version = "1.27.3";
 
   src = fetchFromGitHub {
     owner = "halfgaar";
     repo = "FlashMQ";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YaRHw43XGzJmyiQHKQGLxG4MDqad7YHAPG9I9PjhAFY=";
+    hash = "sha256-C2q29lGLuBvmYhOFciO16bf9SCnIQhDArw/w6BfP/t8=";
   };
 
   nativeBuildInputs = [
