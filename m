From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: drop self from maintainers
Date: Fri, 26 Sep 2025 18:06:30 +0000
Message-ID: <446419.patch.c0b31f35307c@nixpkgs.nixlore.dev>
In-Reply-To: <446419@nixpkgs.nixlore.dev>
References: <446419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446419/commits/c0b31f35307c7b8bab694c87960ddbb1a2c7071a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a35c532adda1e54551150ba27326b4ec643181c6)
---
 pkgs/by-name/ze/zellij/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
index 99a15c2e45ed..5bdeba8e0fad 100644
--- a/pkgs/by-name/ze/zellij/package.nix
+++ b/pkgs/by-name/ze/zellij/package.nix
@@ -88,7 +88,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       therealansh
       _0x4A6F
       abbe
-      pyrox0
       matthiasbeyer
       ryan4yin
     ];
