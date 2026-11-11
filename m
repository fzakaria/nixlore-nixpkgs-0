From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conform: add terlar as maintainer
Date: Wed, 11 Nov 2026 21:13:48 +0000
Message-ID: <586907.patch.5ceb4d63faad@nixpkgs.nixlore.dev>
In-Reply-To: <586907@nixpkgs.nixlore.dev>
References: <586907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586907/commits/5ceb4d63faadb54064027e37eae05e48bf614b30
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conform/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/conform/package.nix b/pkgs/by-name/co/conform/package.nix
index 9d2e3c6596c5..a96c7a677f12 100644
--- a/pkgs/by-name/co/conform/package.nix
+++ b/pkgs/by-name/co/conform/package.nix
@@ -33,6 +33,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       jmgilman
       jk
+      terlar
     ];
     mainProgram = "conform";
   };
