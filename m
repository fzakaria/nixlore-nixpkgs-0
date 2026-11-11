From: "Paolo" <paolo.donorio.demeo@bastion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cachix: 1.14.0 -> 1.15.0
Date: Wed, 11 Nov 2026 13:43:41 +0000
Message-ID: <586728.patch.9f7e02880f22@nixpkgs.nixlore.dev>
In-Reply-To: <586728@nixpkgs.nixlore.dev>
References: <586728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586728/commits/9f7e02880f2219e9073d2ab6a29bc9cc2629279b
X-GitHub-Login: paolo-donorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/cachix/blob/v1.15.0/cachix/CHANGELOG.md

Assisted-by: Claude Code (Sonnet 5.5)
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8dc7893db1b9..de2c83b4492b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3404,13 +3404,13 @@ with haskellLib;
 # Manually maintained
 // (
   let
-    version = "1.14.0";
+    version = "1.15.0";
 
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
       tag = "v${version}";
-      hash = "sha256-Jby8fR/4VkuPd0bnq3DFK9D5IsfXnyCtW9fzH4F69xg=";
+      hash = "sha256-ftyytmVYzl0oUnMTmCBNS7TTMSjqCsHNlnGbswGxYY8=";
     };
   in
   {
