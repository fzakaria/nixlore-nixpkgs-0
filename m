From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: remove unused symbols
Date: Wed, 24 Jun 2026 17:02:18 +0000
Message-ID: <535017.patch.56bba7c6dbef@nixpkgs.nixlore.dev>
In-Reply-To: <535017@nixpkgs.nixlore.dev>
References: <535017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535017/commits/56bba7c6dbefbc939ba42b9746e53f9155c19732
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 633f52c08ecf2677092833ca8e7951b4d31004c8)
---
 nixos/modules/security/acme/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 1f09716c6322..7bce714b2a0b 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -2,13 +2,11 @@
   config,
   lib,
   pkgs,
-  options,
   ...
 }:
 let
 
   cfg = config.security.acme;
-  opt = options.security.acme;
   user = if cfg.useRoot then "root" else "acme";
 
   # Used to calculate timer accuracy for coalescing
