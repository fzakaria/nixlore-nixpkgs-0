From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.3.32.2 -> 0.3.35.1
Date: Sat, 13 Dec 2025 06:44:47 +0000
Message-ID: <470362.patch.087347fbce76@nixpkgs.nixlore.dev>
In-Reply-To: <470362@nixpkgs.nixlore.dev>
References: <470362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470362/commits/087347fbce7606e630dcf4d1cb1700be73f493c9
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 7b18806eef72..f2e1f97a9952 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.3.32-2";
-  hash_aarch64-darwin = "sha256-7GB0Ccfa7/EuWLlp8IM/1db0ThsaKRMmLiU25rZ2sWQ=";
-  version_x86_64-linux = "0.3.32-2";
-  hash_x86_64-linux = "sha256-JH9sH1zzBJkzQnu8MZhZ81xgQGgpzRduQEiap1lmURA=";
+  version_aarch64-darwin = "0.3.35-1";
+  hash_aarch64-darwin = "sha256-iyWioENma74zWkSa+TX/P7vDByz/F8FzY+D9TC2wU6M=";
+  version_x86_64-linux = "0.3.35-1";
+  hash_x86_64-linux = "sha256-rZv5jpH/E7XuodJvFFfI18S+0ku7QZVR1cv/SEA4CVM=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
