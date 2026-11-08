From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: 1.1.9-6 -> 1.2.0-2
Date: Sun, 08 Nov 2026 15:17:09 +0000
Message-ID: <584971.patch.3c202e7d7189@nixpkgs.nixlore.dev>
In-Reply-To: <584971@nixpkgs.nixlore.dev>
References: <584971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584971/commits/3c202e7d7189c4490a8ca9a2c8a787d4a1e86ccf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/package.nix b/pkgs/by-name/lm/lmstudio-bionic/package.nix
index c4c758f716c8..c10dd08c0222 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/package.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio-bionic";
 
-  version_aarch64-darwin = "1.1.9-6";
-  hash_aarch64-darwin = "sha256-hPpmtikwKj2hYUuDl7wtw0QIRXHUJspoWvSuNS7BPDg=";
-  version_x86_64-linux = "1.1.9-6";
-  hash_x86_64-linux = "sha256-I8/UNRlQXa0GQcYebbvI2uER85obNjO2wgSstvNiYZU=";
-  version_aarch64-linux = "1.1.9-6";
-  hash_aarch64-linux = "sha256-cgWnLvEWuuc7Ltb1zfO1zbAhWjTNP8Cw4ieJTzRiQbU=";
+  version_aarch64-darwin = "1.2.0-2";
+  hash_aarch64-darwin = "sha256-a8zeB3y27vxV6a/tenSdbEtFzdCLeLgkDQ8N9SFkjdI=";
+  version_x86_64-linux = "1.2.0-2";
+  hash_x86_64-linux = "sha256-COnpmE7aq93FwppiJmRsPoI+qibXIT2/4dAQXhnjgw0=";
+  version_aarch64-linux = "1.2.0-2";
+  hash_aarch64-linux = "sha256-kUxxYLYgTdMcuzlVpqte3cUZ30QvuS26eXNDEz2b9lg=";
 
   meta = {
     description = "Bionic is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
