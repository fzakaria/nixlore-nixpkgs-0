From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] tpm-trust: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:20 +0000
Message-ID: <557134.patch.94f208b1fb14@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/94f208b1fb144154aa8a8013ea75008c6e6c805e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tpm-trust appears to build fine with this unpinned. originally pinned in
the init pr, with no obvious indication as to why.
---
 pkgs/by-name/tp/tpm-trust/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tpm-trust/package.nix b/pkgs/by-name/tp/tpm-trust/package.nix
index eec81092994c..5a0a3329a04f 100644
--- a/pkgs/by-name/tp/tpm-trust/package.nix
+++ b/pkgs/by-name/tp/tpm-trust/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   installShellFiles,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "tpm-trust";
   version = "0.4.1";
 
