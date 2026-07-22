From: "Simon Shine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-readme: add sshine as maintainer
Date: Wed, 22 Jul 2026 07:25:12 +0000
Message-ID: <544460.patch.a0c6b7f034a4@nixpkgs.nixlore.dev>
In-Reply-To: <544460@nixpkgs.nixlore.dev>
References: <544460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544460/commits/a0c6b7f034a4120d98304ea63dc5923b2aefaa78
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sshine is also the upstream co-maintainer for cargo-readme
---
 pkgs/by-name/ca/cargo-readme/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-readme/package.nix b/pkgs/by-name/ca/cargo-readme/package.nix
index 0bd0b9c113d6..afa1575584df 100644
--- a/pkgs/by-name/ca/cargo-readme/package.nix
+++ b/pkgs/by-name/ca/cargo-readme/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       baloo
       matthiasbeyer
+      sshine
     ];
   };
 })
