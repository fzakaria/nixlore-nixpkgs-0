From: "Alexey Abel" <dev@abelonline>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ente-cli: 0.2.3 -> 0.3.0
Date: Mon, 05 Oct 2026 15:05:43 +0000
Message-ID: <570543.patch.2e408bc09f23@nixpkgs.nixlore.dev>
In-Reply-To: <570543@nixpkgs.nixlore.dev>
References: <570543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570543/commits/2e408bc09f238457e5ca8e57ff8f7e6160dcc7c8
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ente/ente/releases/tag/cli-v0.3.0

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/en/ente-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index 44fcafa74a91..d2b93d1aa623 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -10,19 +10,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "ente-cli";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-qKMFoNtD5gH0Y+asD0LR5d3mxGpr2qVWXIUzJTSezeI=";
+    hash = "sha256-sGix4XmcKDH/jU+lUYaTKRvzfe2vUIsVajjNyFQt/qQ=";
     sparseCheckout = [ "cli" ];
   };
 
   modRoot = "./cli";
 
-  vendorHash = "sha256-Gg1mifMVt6Ma8yQ/t0R5nf6NXbzLZBpuZrYsW48p0mw=";
+  vendorHash = "sha256-uUI0P2uor0UIssVdC5wos2E/3gPgigG7ozBpSKoDKEc=";
 
   env.CGO_ENABLED = 0;
 
