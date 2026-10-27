From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.1.8-10 -> 1.1.9-6
Date: Tue, 27 Oct 2026 21:40:05 +0000
Message-ID: <579804.patch.0005d2cf6d0c@nixpkgs.nixlore.dev>
In-Reply-To: <579804@nixpkgs.nixlore.dev>
References: <579804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579804/commits/0005d2cf6d0cad6c8cfdaeb83ca9e693438155b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index ffb1de3bab02..c4c758f716c8 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.1.8-10";
-  hash_aarch64-darwin = "sha256-Q6tNoah/HEoQU/t+W+/EZJnxy02oH718uBdxsixKNz8=";
-  version_x86_64-linux = "1.1.8-10";
-  hash_x86_64-linux = "sha256-g1xIXoNGwLOroY2el5UkqGJXvfXMpImughaSgxKlgAE=";
-  version_aarch64-linux = "1.1.8-10";
-  hash_aarch64-linux = "sha256-6QRljzt6sf3obN6T69fLP4G0eFuiKTcVVzl/dmxVAnI=";
+  version_aarch64-darwin = "1.1.9-6";
+  hash_aarch64-darwin = "sha256-hPpmtikwKj2hYUuDl7wtw0QIRXHUJspoWvSuNS7BPDg=";
+  version_x86_64-linux = "1.1.9-6";
+  hash_x86_64-linux = "sha256-I8/UNRlQXa0GQcYebbvI2uER85obNjO2wgSstvNiYZU=";
+  version_aarch64-linux = "1.1.9-6";
+  hash_aarch64-linux = "sha256-cgWnLvEWuuc7Ltb1zfO1zbAhWjTNP8Cw4ieJTzRiQbU=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
