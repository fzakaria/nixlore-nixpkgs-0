From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1111.21308 -> 26.1117.41037
Date: Sat, 21 Nov 2026 00:05:31 +0000
Message-ID: <591086.patch.91dc380048b7@nixpkgs.nixlore.dev>
In-Reply-To: <591086@nixpkgs.nixlore.dev>
References: <591086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591086/commits/91dc380048b7df3946c2df2e500ff72a0e55673e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatgpt/package.nix |  2 +-
 pkgs/by-name/ch/chatgpt/source.json | 24 ++++++++++++------------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 63cb8bd484c4..6237a46a67e0 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       }
 
       # Resolve the default runtime root to the nix store.
-      replaceInBundle 4 'homedir(),".cache","codex-runtimes")' 'homedir()&&"${finalAttrs.passthru.primaryRuntime}/lib")'
+      replaceInBundle 6 'homedir(),".cache","codex-runtimes")' 'homedir()&&"${finalAttrs.passthru.primaryRuntime}/lib")'
 
       # Refuse to install or update it.
       replaceInBundle 1 '="manual_install"}){' '="manual_install"}){throw Error("The Codex runtime is managed by Nix.");'
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 8e990795e42d..c4bd113b522e 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,30 +1,30 @@
 {
   "aarch64-darwin": {
-    "version": "26.1111.21308",
+    "version": "26.1117.41037",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1111.21308.zip",
-      "hash": "sha256-gYbjm7FmGZ9kiXnH4mwUiRkIkF2j9FS45vwsI6c5uuc="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1117.41037.zip",
+      "hash": "sha256-vApC0Bqb3t4cHCuHYVGoGFYNax6vH0WuQC09IinDQiA="
     }
   },
   "aarch64-linux": {
-    "version": "26.1111.21308",
+    "version": "26.1117.41037",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1111.21308_arm64.deb",
-      "hash": "sha256-xcWqCQlo73oosnyu09AzdIidfIJQdogU60yuXZudmiU="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1117.41037_arm64.deb",
+      "hash": "sha256-cUFG6cZnsmob1OV2M8VEM0qe1Hw5mYm/2Yz3ZBQL3FM="
     },
     "primaryRuntime": null
   },
   "x86_64-linux": {
-    "version": "26.1111.21308",
+    "version": "26.1117.41037",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1111.21308_amd64.deb",
-      "hash": "sha256-S0Q7xVc1ChsZO8LxuuIHyeo8n7XZT3yUpdPbqotVI1I="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1117.41037_amd64.deb",
+      "hash": "sha256-gw4lG2ykrUX+aQQSenkOjwD3wm7UyAOUc/cyPHxOJpI="
     },
     "primaryRuntime": {
-      "version": "26.1030.10813",
+      "version": "26.1119.11507",
       "src": {
-        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1030.10813/codex-primary-runtime-linux-x64-26.1030.10813.tar.xz",
-        "hash": "sha256-PP4SGXSACkAYYk7dIvQqDlfocoWQQgzVMG9v0Zfxe7I="
+        "url": "https://persistent.oaistatic.com/codex-primary-runtime/26.1119.11507/codex-primary-runtime-linux-x64-26.1119.11507.tar.xz",
+        "hash": "sha256-0vxX4MO9Fm++ofbjzFZf0UQygLDRplX3V8ldwg74lBQ="
       }
     }
   }
