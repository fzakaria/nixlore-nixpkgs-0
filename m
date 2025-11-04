From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sx: add liberodark to maintainers
Date: Tue, 04 Nov 2025 10:37:27 +0000
Message-ID: <458414.patch.9fe1174d8f12@nixpkgs.nixlore.dev>
In-Reply-To: <458414@nixpkgs.nixlore.dev>
References: <458414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458414/commits/9fe1174d8f128296545cca4b1888f4b307043870
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
index e9dc2bebe1b5..2ba36a610c82 100644
--- a/pkgs/by-name/sx/sx/package.nix
+++ b/pkgs/by-name/sx/sx/package.nix
@@ -57,6 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "sx";
     maintainers = with lib.maintainers; [
       thiagokokada
+      liberodark
     ];
     platforms = lib.platforms.linux;
   };
