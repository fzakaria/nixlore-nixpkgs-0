From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smtp4dev: remove defelo from maintainers
Date: Wed, 25 Nov 2026 09:11:54 +0000
Message-ID: <592951.patch.7da08357729f@nixpkgs.nixlore.dev>
In-Reply-To: <592951@nixpkgs.nixlore.dev>
References: <592951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592951/commits/7da08357729f245b578d830720839cd68d82828e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smtp4dev/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 688c80cb603b..ff7d55710915 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -67,7 +67,6 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       rucadi
       jchw
-      defelo
     ];
     platforms = lib.platforms.unix;
   };
