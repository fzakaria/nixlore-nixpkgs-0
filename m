From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.2.0-2 -> 1.2.2-3
Date: Fri, 20 Nov 2026 21:21:01 +0000
Message-ID: <591005.patch.5bc3c7fc8126@nixpkgs.nixlore.dev>
In-Reply-To: <591005@nixpkgs.nixlore.dev>
References: <591005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591005/commits/5bc3c7fc812662bf25c9e1b7ed2abc1eca5d7046
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index c10dd08c0222..5e10f8db456f 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.2.0-2";
-  hash_aarch64-darwin = "sha256-a8zeB3y27vxV6a/tenSdbEtFzdCLeLgkDQ8N9SFkjdI=";
-  version_x86_64-linux = "1.2.0-2";
-  hash_x86_64-linux = "sha256-COnpmE7aq93FwppiJmRsPoI+qibXIT2/4dAQXhnjgw0=";
-  version_aarch64-linux = "1.2.0-2";
-  hash_aarch64-linux = "sha256-kUxxYLYgTdMcuzlVpqte3cUZ30QvuS26eXNDEz2b9lg=";
+  version_aarch64-darwin = "1.2.2-3";
+  hash_aarch64-darwin = "sha256-8TiUOb2AY9LLCeAywL4zq8jPW7zbN2TrLmMWsgSLswI=";
+  version_x86_64-linux = "1.2.2-3";
+  hash_x86_64-linux = "sha256-KjGPifqlxw/T+RzyDbMpDOQhG8gaYEQKcKXZln+aW70=";
+  version_aarch64-linux = "1.2.2-3";
+  hash_aarch64-linux = "sha256-NpkL2OXww3g4LNgRbYabDOcQY92YHvFHbn7XT+swsHA=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
