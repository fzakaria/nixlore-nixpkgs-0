From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.21.1 -> 0.21.2
Date: Thu, 19 Nov 2026 19:46:49 +0000
Message-ID: <590569.patch.bc4e920e9410@nixpkgs.nixlore.dev>
In-Reply-To: <590569@nixpkgs.nixlore.dev>
References: <590569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590569/commits/bc4e920e941018d0c24474f1632aea621ab73033
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dandavison/delta/releases/tag/0.21.2
Diff: https://github.com/dandavison/delta/compare/0.21.1...0.21.2
---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 9f7a6969aef0..4c5627a0c650 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.21.1";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-ngDvhqttASs0t6gbeZd7mIL0U/ASUf1zJDwtSoWRrQE=";
+    hash = "sha256-Fnhz+ionnfZEu6TojirLUo1JareRQpy1ZSCSwX/OFYA=";
   };
 
-  cargoHash = "sha256-yh3r/AbnXsfScsV9CH7MzBbu1DEUWr1JtlOab54I47M=";
+  cargoHash = "sha256-RH36qLMoAySdChGuUn5bXXzHdAYETLBAi+5dp8XWI6o=";
 
   nativeBuildInputs = [
     installShellFiles
