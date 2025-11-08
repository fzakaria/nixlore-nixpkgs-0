From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-cli: add yzx9 to maintainers
Date: Sat, 08 Nov 2025 15:59:41 +0000
Message-ID: <459792.patch.127ab4e56221@nixpkgs.nixlore.dev>
In-Reply-To: <459792@nixpkgs.nixlore.dev>
References: <459792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459792/commits/127ab4e56221740e759fa1f7d5371f5f74630e8b
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 23c4411b51b1..8a38d0476580 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -110,6 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       cloudripper
       thardin
+      yzx9
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
