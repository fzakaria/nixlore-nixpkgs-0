From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ecwolf: Add keenanweaver as a maintainer
Date: Fri, 24 Apr 2026 22:59:12 +0000
Message-ID: <513217.patch.c50ca25fc84b@nixpkgs.nixlore.dev>
In-Reply-To: <513217@nixpkgs.nixlore.dev>
References: <513217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513217/commits/c50ca25fc84b4401786e1768315ffcafed9f947f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecwolf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index ee0f4b64ea1b..3278c8f18365 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       jayman2000
+      keenanweaver
     ];
     platforms = lib.platforms.all;
   };
