From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] crate2nix: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:09 +0000
Message-ID: <480301.patch.c0e6f3b28533@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/c0e6f3b285335e7e0cfd1c0d5926eef9d6945dde
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crate2nix/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 3b5dc41b22c1..347bf5eb39b5 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -62,7 +62,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       kolloch
       cole-h
-      kranzes
     ];
   };
 }
