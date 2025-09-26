From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: drop self from maintainers
Date: Fri, 26 Sep 2025 15:03:34 +0000
Message-ID: <446369.patch.a35c532adda1@nixpkgs.nixlore.dev>
In-Reply-To: <446369@nixpkgs.nixlore.dev>
References: <446369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446369/commits/a35c532adda1e54551150ba27326b4ec643181c6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
