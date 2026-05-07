From: "davidlghellin" <hola@devel0pez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sail: 0.6.1 -> 0.6.2
Date: Thu, 07 May 2026 20:48:51 +0000
Message-ID: <517806.patch.ea67aaa37fed@nixpkgs.nixlore.dev>
In-Reply-To: <517806@nixpkgs.nixlore.dev>
References: <517806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517806/commits/ea67aaa37fed6a73445d9fa22fdb982c560d4740
X-GitHub-Login: davidlghellin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix
index 55d521c23026..d130bf867808 100644
--- a/pkgs/by-name/sa/sail/package.nix
+++ b/pkgs/by-name/sa/sail/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sail";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "lakehq";
     repo = "sail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QHlfK9gTTRObFJSPQFe8tQZRa8mRIA87TFZIwJV0nWs=";
+    hash = "sha256-JztSvtfxcFolZi/4r+PfUTAIYEKPfw2B1QnZIE7E9GU=";
   };
 
-  cargoHash = "sha256-XMEyfLB/O7MA1dNY40UDv4OOyMKiJwgUm93XhxDyz4k=";
+  cargoHash = "sha256-amscI9cLkhWKGv6txN3hGzpbS7KAzHvLF0q98yAal8Y=";
 
   cargoBuildFlags = [
     "-p"
