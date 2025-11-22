From: "alexphanna" <ahanna0608@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] material-symbols: add alexphanna as maintainer
Date: Sat, 22 Nov 2025 02:54:04 +0000
Message-ID: <463910.patch.cdd3ca5fa21f@nixpkgs.nixlore.dev>
In-Reply-To: <463910@nixpkgs.nixlore.dev>
References: <463910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463910/commits/cdd3ca5fa21fd35c42f4c9d4aa2c33bc998be4cf
X-GitHub-Login: alexphanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index 294bd3701af6..82e386526128 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -39,6 +39,7 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [
       fufexan
       luftmensch-luftmensch
+      alexphanna
     ];
     platforms = lib.platforms.all;
   };
