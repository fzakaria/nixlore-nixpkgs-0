From: "shhht" <118352823+shhht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Remove myself from the mainsail maintainers
Date: Mon, 23 Feb 2026 13:27:49 +0000
Message-ID: <493322.patch.16958dcf320e@nixpkgs.nixlore.dev>
In-Reply-To: <493322@nixpkgs.nixlore.dev>
References: <493322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493322/commits/16958dcf320e47a5485aba010ee5e630ad1afc3b
X-GitHub-Login: shhht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mainsail/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/mainsail/package.nix b/pkgs/by-name/ma/mainsail/package.nix
index 2118f7775d5a..b4930f6d226b 100644
--- a/pkgs/by-name/ma/mainsail/package.nix
+++ b/pkgs/by-name/ma/mainsail/package.nix
@@ -44,7 +44,6 @@ buildNpmPackage rec {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      shhht
       lovesegfault
       wulfsta
     ];
