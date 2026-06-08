From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fastfetch: 2.63.1 -> 2.64.2
Date: Mon, 08 Jun 2026 14:36:52 +0000
Message-ID: <529553.patch.2a004027d77f@nixpkgs.nixlore.dev>
In-Reply-To: <529553@nixpkgs.nixlore.dev>
References: <529553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529553/commits/2a004027d77f0281720b193e80a7d95bde2f70ef
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastfetch-cli/fastfetch/releases/tag/2.64.2
Diff: https://github.com/fastfetch-cli/fastfetch/compare/2.63.1...2.64.2
---
 pkgs/by-name/fa/fastfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 1149ffdad002..b1e4cc25a67b 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -66,7 +66,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch";
-  version = "2.63.1";
+  version = "2.64.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-6c3vA8AFSfew1TdSeUmJ4mIbFyDaJPVWUc93iZyqRY0=";
+    hash = "sha256-isSVcmtNglHy7+F3yemGyY8Jnsy3h5mjOnl159CyJ2Q=";
   };
 
   outputs = [
