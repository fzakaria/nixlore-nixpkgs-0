From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.1.2-11 -> 1.1.7-7
Date: Sun, 04 Oct 2026 16:13:37 +0000
Message-ID: <570214.patch.37b645c42776@nixpkgs.nixlore.dev>
In-Reply-To: <570214@nixpkgs.nixlore.dev>
References: <570214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570214/commits/37b645c427760ea36ad8da7f1c46176b76ad049c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index 951636be5a54..a1b217dd5d28 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.1.2-11";
-  hash_aarch64-darwin = "sha256-n8zlQx2iDdZ8ac3opOfPIIl0q3nPNmR8+piWs0cD4PM=";
-  version_x86_64-linux = "1.1.2-11";
-  hash_x86_64-linux = "sha256-g1NDcroAtP7sU+ea3dq0bZ1oyvQLUxbpl+ONFbDhwME=";
-  version_aarch64-linux = "1.1.2-11";
-  hash_aarch64-linux = "sha256-0BX0IU8MW7E5wR06LP+xG6uxXOAD+PK+x1J94smKFcw=";
+  version_aarch64-darwin = "1.1.7-7";
+  hash_aarch64-darwin = "sha256-0HxGsvlFtCKnwUTsBCi3Z50hEgw5+vvKRz2WFbXfQ8g=";
+  version_x86_64-linux = "1.1.7-7";
+  hash_x86_64-linux = "sha256-0qLX0stoxDUqhL5tmbJDXxT4DVAPIkxyARPnqLCu/l8=";
+  version_aarch64-linux = "1.1.7-7";
+  hash_aarch64-linux = "sha256-XEbfluRqMxFEVNC1VtK66Y8xLV7F6RExoYp/oUabxCA=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
