From: "ADoyle" <adoyle.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: fix license
Date: Wed, 28 Oct 2026 08:17:30 +0000
Message-ID: <579964.patch.df54bfafd3e2@nixpkgs.nixlore.dev>
In-Reply-To: <579964@nixpkgs.nixlore.dev>
References: <579964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579964/commits/df54bfafd3e241de6ea26ec98e7146591052600f
X-GitHub-Login: adoyle-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
index 1d28d4f71d90..c8989601f38e 100644
--- a/pkgs/by-name/rt/rtk/package.nix
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -89,7 +89,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/rtk-ai/rtk/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       asl20
-      bsl11
     ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "rtk";
