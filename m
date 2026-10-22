From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxhash: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 12:05:29 +0000
Message-ID: <577339.patch.4ecc5e783b49@nixpkgs.nixlore.dev>
In-Reply-To: <577339@nixpkgs.nixlore.dev>
References: <577339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577339/commits/4ecc5e783b4995941f41551bb25fcfafe1fb7e2e
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xxhash has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/xx/xxhash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xx/xxhash/package.nix b/pkgs/by-name/xx/xxhash/package.nix
index 533f638305f6..5d91f87d8186 100644
--- a/pkgs/by-name/xx/xxhash/package.nix
+++ b/pkgs/by-name/xx/xxhash/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     mainProgram = "xxhsum";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
     platforms = lib.platforms.all;
     pkgConfigModules = [
       "libxxhash"
