From: "Danny Solivan" <dark@nightconcept.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.36.1 -> 0.39.0
Date: Fri, 24 Jul 2026 00:42:53 +0000
Message-ID: <545080.patch.9714261b91bd@nixpkgs.nixlore.dev>
In-Reply-To: <545080@nixpkgs.nixlore.dev>
References: <545080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545080/commits/9714261b91bd4078eab3de10224c5a0a198fc9dd
X-GitHub-Login: nightconcept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 7ee5ead54663..8a7ee6e645b7 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -18,18 +18,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.36.1";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-260gORAxU0l3gxv4ojUSmdNgHvdLpQNPdLkn8ze4HGA=";
+    hash = "sha256-8bNEdxWPXlF63UHBw8ooq0ZOcKufFLCcO+pd5BKaO0M=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-P9XonyY+gC0ni8WqkMPWJW6AjU4EBB7BEjxZ3U/q2qM=";
+  cargoHash = "sha256-CXmrGHHQ7AWfCbpsmo+X+VpmLxijtE4Q5/g6q8/8gYQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
