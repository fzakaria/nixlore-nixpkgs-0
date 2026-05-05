From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssh-tpm-agent: 0.8.0 -> 0.9.0
Date: Tue, 05 May 2026 12:27:54 +0000
Message-ID: <516845.patch.208a19e05a8e@nixpkgs.nixlore.dev>
In-Reply-To: <516845@nixpkgs.nixlore.dev>
References: <516845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516845/commits/208a19e05a8eba6844d9681e6175a6fbd4383c9c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Foxboron/ssh-tpm-agent/releases/tag/v0.9.0
Diff: https://github.com/Foxboron/ssh-tpm-agent/compare/v0.8.0...v0.9.0
---
 pkgs/by-name/ss/ssh-tpm-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
index 4b898e472918..a7fe43b561b4 100644
--- a/pkgs/by-name/ss/ssh-tpm-agent/package.nix
+++ b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "ssh-tpm-agent";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "Foxboron";
     repo = "ssh-tpm-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CSxZctiQ/d4gzCUtfx9Oetb8s0XpHf3MPH/H0XaaVgg=";
+    hash = "sha256-BF4O/vgguTQtgIch2akOq5ZJWyB+/evBYtxfjh9HFYI=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-84ZB1B+RczJS08UToCWvvVfWrD62IQxy0XoBwn+wBkc=";
+  vendorHash = "sha256-N7JuMUy5Z+HVhxsqESlBkHcHVipRYM8ncx/wR77k1fw=";
 
   buildInputs = [
     openssl
