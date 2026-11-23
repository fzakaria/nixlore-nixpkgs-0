From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-language-server: 26.6.0 -> 26.11.0
Date: Mon, 23 Nov 2026 09:12:37 +0000
Message-ID: <592036.patch.41b629436b69@nixpkgs.nixlore.dev>
In-Reply-To: <592036@nixpkgs.nixlore.dev>
References: <592036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592036/commits/41b629436b69b4546b61cd969531b88549b0901a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ansible/vscode-ansible/compare/v26.6.0...v26.11.0

Changelog: https://github.com/ansible/vscode-ansible/releases/tag/v26.11.0
---
 .../language-servers/ansible-language-server/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
index ff3bc5d6efb4..f22703fcc2b1 100644
--- a/pkgs/development/tools/language-servers/ansible-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
@@ -12,13 +12,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansible-language-server";
   version = finalAttrs.vscodeAnsibleVersion; # Language server version from the repo at packages/ansible-language-server/package.json is stuck at 0.0.0
-  vscodeAnsibleVersion = "26.6.0"; # vscode-ansible version
+  vscodeAnsibleVersion = "26.11.0"; # vscode-ansible version
 
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "vscode-ansible";
     tag = "v${finalAttrs.vscodeAnsibleVersion}";
-    hash = "sha256-GmeEVZumm+dfQFYLL8+Lf5usPw17a0vOZIe7ApTzFGI=";
+    hash = "sha256-p+0GHLQDMnSLKq8fvI7RM+P2V8EHnyyyS16ypFbjwqo=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-BJkPE4dNDNIUL6+LeFXTTCWNf5njItHuM/rHMkmxLJk=";
+    hash = "sha256-SSRcA4GQ8yAQ7l5hoB52RuuFjSMrmKCKpDM/QksoZUo=";
   };
 
   buildPhase = ''
