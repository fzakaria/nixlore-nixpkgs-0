From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.3.22.1 -> 0.3.23.3
Date: Fri, 15 Aug 2025 05:27:15 +0000
Message-ID: <433900.patch.91798162b991@nixpkgs.nixlore.dev>
In-Reply-To: <433900@nixpkgs.nixlore.dev>
References: <433900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433900/commits/91798162b9910201adf46946aa49be2cca67acf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95c8b69ae90cebd01a5eed28996a4f0724071e6a)
---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 3146d449ad56..1f3d4c6dbdd4 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.3.22-1";
-  hash_aarch64-darwin = "sha256-rmIZ+NIfryZUc1nZZD36oxICGjBReO4SMCCOr9p5ID8=";
-  version_x86_64-linux = "0.3.22-1";
-  hash_x86_64-linux = "sha256-oqukPQ0kSiBpDIePwSKTC4gpbFmGZ+CaNf7p8z65xAE=";
+  version_aarch64-darwin = "0.3.23-3";
+  hash_aarch64-darwin = "sha256-Jfx4Fx9mlrdGckE2ML3eTQHfgglEELOYJYxibRiAB7c=";
+  version_x86_64-linux = "0.3.23-3";
+  hash_x86_64-linux = "sha256-FG3CzD6UjuPYXImjTkKTozpTQVGk8JLqxhJxTS9qjuo=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
