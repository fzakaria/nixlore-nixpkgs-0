From: "Matt Currie" <me@mattcurrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rgbds: add mattcurrie as maintainer
Date: Tue, 17 Mar 2026 09:44:37 +0000
Message-ID: <500678.patch.424752e2341c@nixpkgs.nixlore.dev>
In-Reply-To: <500678@nixpkgs.nixlore.dev>
References: <500678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500678/commits/424752e2341c2897c0bf3d91e758f7a3e6a71061
X-GitHub-Login: mattcurrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgbds/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rg/rgbds/package.nix b/pkgs/by-name/rg/rgbds/package.nix
index 5a005cb82c9d..fb53688b0bb2 100644
--- a/pkgs/by-name/rg/rgbds/package.nix
+++ b/pkgs/by-name/rg/rgbds/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     maintainers = with lib.maintainers; [
       NieDzejkob
+      mattcurrie
     ];
     platforms = lib.platforms.all;
   };
