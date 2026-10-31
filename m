From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dotenv-cli: 11.0.0 -> 11.1.0
Date: Sat, 31 Oct 2026 20:35:34 +0000
Message-ID: <581524.patch.1e3690f7e112@nixpkgs.nixlore.dev>
In-Reply-To: <581524@nixpkgs.nixlore.dev>
References: <581524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581524/commits/1e3690f7e1128566de777aecf41389579b6f0f69
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/entropitor/dotenv-cli/releases/tag/v11.1.0

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/do/dotenv-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotenv-cli/package.nix b/pkgs/by-name/do/dotenv-cli/package.nix
index 0e02e4cb0f2e..54adc90e3437 100644
--- a/pkgs/by-name/do/dotenv-cli/package.nix
+++ b/pkgs/by-name/do/dotenv-cli/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dotenv-cli";
-  version = "11.0.0";
+  version = "11.1.0";
 
   src = fetchFromGitHub {
     owner = "entropitor";
     repo = "dotenv-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oPgi2l6YNt7WyaOzr7EkjgXOitpw9PY7tmN86bUM88Q=";
+    hash = "sha256-09FQvqGSdsfSgPNengKoiqUVcfmq3LzHgdsw87SR9sE=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
