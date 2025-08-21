From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] p2pool: add jk to maintainers
Date: Thu, 21 Aug 2025 14:12:39 +0000
Message-ID: <435582.patch.2c3773b88cc9@nixpkgs.nixlore.dev>
In-Reply-To: <435582@nixpkgs.nixlore.dev>
References: <435582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435582/commits/2c3773b88cc924035d7affcaaa3c9e172bd5d857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 236708037769206fea8b6dbd32086fd6f539224a)
---
 pkgs/by-name/p2/p2pool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/p2/p2pool/package.nix b/pkgs/by-name/p2/p2pool/package.nix
index 54ce621c1a58..234466f9006b 100644
--- a/pkgs/by-name/p2/p2pool/package.nix
+++ b/pkgs/by-name/p2/p2pool/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ratsclub
       JacoMalan1
+      jk
     ];
     mainProgram = "p2pool";
     platforms = lib.platforms.all;
