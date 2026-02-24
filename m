From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.2.2 -> 0.4.4.1
Date: Tue, 24 Feb 2026 19:08:35 +0000
Message-ID: <493752.patch.7f7473cf1222@nixpkgs.nixlore.dev>
In-Reply-To: <493752@nixpkgs.nixlore.dev>
References: <493752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493752/commits/7f7473cf122274ca6dda5613484fa5254aedf7d4
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 62fc10afcfd6..1e0a4772ee54 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.4.2-2";
-  hash_aarch64-darwin = "sha256-JadulYyHiXK+sQdp7Y6m5lQkkPkzut9O9Lc9kcW7bR4=";
-  version_x86_64-linux = "0.4.2-2";
-  hash_x86_64-linux = "sha256-JxGlqgsuLcW81mOIcntVFSHv19zSFouIChgz/egc+J0=";
+  version_aarch64-darwin = "0.4.4-1";
+  hash_aarch64-darwin = "sha256-M2dqD0eBStntn8Yz/4Ets9NDCW0S1AZ052qH+qCNIjE=";
+  version_x86_64-linux = "0.4.4-1";
+  hash_x86_64-linux = "sha256-K42P5HgYby9fsUfc/DsFEOSngofS3kHMcG2an1VQJAY=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
