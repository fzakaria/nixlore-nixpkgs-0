From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: add yvnth as maintainer
Date: Sun, 20 Sep 2026 22:32:51 +0000
Message-ID: <565361.patch.c941eb48f2fd@nixpkgs.nixlore.dev>
In-Reply-To: <565361@nixpkgs.nixlore.dev>
References: <565361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565361/commits/c941eb48f2fd675a9f403fa4c0a1b387549a944d
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index abf868f23623..0f8efc35e4ad 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       astavie
       atomicptr
+      yvnth
     ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isMusl;
