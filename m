From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] duckmarines: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:58 +0000
Message-ID: <570393.patch.9fcb4e922456@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/9fcb4e9224562bfcfa0c7687a27117626de68438
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckmarines/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 436023074cce..cf93484fbfa1 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchurl,
   love,
-  lua,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -48,7 +47,6 @@ stdenv.mkDerivation rec {
     zip
   ];
   buildInputs = [
-    lua
     love
   ];
 
