From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] radicle-httpd: add defelo as maintainer
Date: Sun, 04 Jan 2026 13:09:32 +0000
Message-ID: <476850.patch.b5e15007cf3b@nixpkgs.nixlore.dev>
In-Reply-To: <476850@nixpkgs.nixlore.dev>
References: <476850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476850/commits/b5e15007cf3bbfa48c27fde517301a8e66ec00b6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-httpd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 490120aa2580..1db4bcd36534 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       gador
       lorenzleutgeb
+      defelo
     ];
     mainProgram = "radicle-httpd";
   };
