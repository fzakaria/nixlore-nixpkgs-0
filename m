From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] super-productivity: add yzx9 as maintainer
Date: Sun, 22 Nov 2026 08:20:03 +0000
Message-ID: <591637.patch.3758d99301e0@nixpkgs.nixlore.dev>
In-Reply-To: <591637@nixpkgs.nixlore.dev>
References: <591637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591637/commits/3758d99301e0544437f0c273fa664a4f0fe774ef
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/su/super-productivity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 0907d8f0c7e1..bd4eb650d7f6 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -211,6 +211,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pineapplehunter
       tebriel
+      yzx9
     ];
     mainProgram = "superproductivity";
   };
