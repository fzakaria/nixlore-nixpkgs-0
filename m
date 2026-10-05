From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] mrrescue: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:01 +0000
Message-ID: <570393.patch.0fd2ad4f6351@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/0fd2ad4f6351f162923bee503a5aca94edcdbfba
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrrescue/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index f765f4c6c75f..a878c9794d38 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -41,7 +40,6 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    lua
     love
     makeWrapper
     strip-nondeterminism
