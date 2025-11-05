From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duo-unix: 2.2.1 -> 2.2.3
Date: Wed, 05 Nov 2025 10:22:53 +0000
Message-ID: <458779.patch.b26511aba450@nixpkgs.nixlore.dev>
In-Reply-To: <458779@nixpkgs.nixlore.dev>
References: <458779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458779/commits/b26511aba45063caf5aa94ac98f0ce39b2eef3cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duo-unix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duo-unix/package.nix b/pkgs/by-name/du/duo-unix/package.nix
index 0ba3cf5f09dc..f63ac67da39b 100644
--- a/pkgs/by-name/du/duo-unix/package.nix
+++ b/pkgs/by-name/du/duo-unix/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "duo-unix";
-  version = "2.2.1";
+  version = "2.2.3";
 
   src = fetchurl {
     url = "https://dl.duosecurity.com/duo_unix-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-43a+BYWzw9ETpYjxlSXjV83uJG1prrjoYMv0/dv5AMo=";
+    hash = "sha256-t7MBY4P0Nz4m3FZv7LlOe4uX632bVGR9zKNyeQAYwD4=";
   };
 
   buildInputs = [
