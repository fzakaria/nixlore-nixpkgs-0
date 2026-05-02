From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morse_cli: 1.16.4 -> 1.17.8
Date: Sat, 02 May 2026 02:07:11 +0000
Message-ID: <515707.patch.8f1ac3b3a04a@nixpkgs.nixlore.dev>
In-Reply-To: <515707@nixpkgs.nixlore.dev>
References: <515707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515707/commits/8f1ac3b3a04add6310cfbfaa26560f32dd44c7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morse_cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
index 3d980ed565fc..3b697e72a353 100644
--- a/pkgs/by-name/mo/morse_cli/package.nix
+++ b/pkgs/by-name/mo/morse_cli/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "morse-cli";
-  version = "1.16.4";
+  version = "1.17.8";
 
   src = fetchFromGitHub {
     owner = "MorseMicro";
     repo = "morse_cli";
     tag = finalAttrs.version;
-    hash = "sha256-EhrKMMbWJ6gweAt2EudyO7vHZ9ITjRYagE4k+QuUnOo=";
+    hash = "sha256-K0J6iqUsEo1zuXnlPLxGUDipsMSRu2w4vW5lna/HJyU=";
   };
 
   buildInputs = [
