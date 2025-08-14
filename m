From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastfetch: 2.49.0 -> 2.50.1
Date: Thu, 14 Aug 2025 11:00:18 +0000
Message-ID: <433628.patch.8c8ab1a7879c@nixpkgs.nixlore.dev>
In-Reply-To: <433628@nixpkgs.nixlore.dev>
References: <433628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433628/commits/8c8ab1a7879c17edaead2e89fc418edad15418a9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastfetch-cli/fastfetch/releases/tag/2.50.0
Diff: https://github.com/fastfetch-cli/fastfetch/compare/2.49.0...2.50.0

Changelog: https://github.com/fastfetch-cli/fastfetch/releases/tag/2.50.1
Diff: https://github.com/fastfetch-cli/fastfetch/compare/2.50.0...2.50.1
---
 pkgs/by-name/fa/fastfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 3c8a231779c1..fb13d4fc3581 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -59,13 +59,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch";
-  version = "2.49.0";
+  version = "2.50.1";
 
   src = fetchFromGitHub {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-M1/VThHWRB6MbmPpHcgaM3j07kmuj0RnjblKo54RatY=";
+    hash = "sha256-BYIusMRXf+zTlY0UahJogV9JsXD/42bHqTSFL+kExIw=";
   };
 
   outputs = [
