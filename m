From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rumdl: add yiyu as maintainer
Date: Wed, 11 Nov 2026 08:25:32 +0000
Message-ID: <586610.patch.9167d822fff8@nixpkgs.nixlore.dev>
In-Reply-To: <586610@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610/commits/9167d822fff8899ecea893c2904161ada48a4fbc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 9d0de7913886..750bb00cb336 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -84,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       kachick
       hasnep
       faukah
+      yiyu
     ];
     mainProgram = "rumdl";
     platforms = with lib.platforms; unix ++ windows;
