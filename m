From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autoenv: set license
Date: Wed, 06 May 2026 09:11:12 +0000
Message-ID: <517232.patch.ce5e5116a00c@nixpkgs.nixlore.dev>
In-Reply-To: <517232@nixpkgs.nixlore.dev>
References: <517232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517232/commits/ce5e5116a00c234decb2098ddcfa2fa62243ae57
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reason: no license found in source code
---
 pkgs/by-name/zs/zsh-autoenv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zs/zsh-autoenv/package.nix b/pkgs/by-name/zs/zsh-autoenv/package.nix
index 63d7bc8b9484..09bdf8afca26 100644
--- a/pkgs/by-name/zs/zsh-autoenv/package.nix
+++ b/pkgs/by-name/zs/zsh-autoenv/package.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/Tarrasch/zsh-autoenv";
     mainProgram = "zsh-autoenv-share";
     platforms = lib.platforms.all;
+    license = lib.licenses.unfree;
   };
 }
