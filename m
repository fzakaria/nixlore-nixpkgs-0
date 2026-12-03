From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] turingdb: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:48 +0000
Message-ID: <597230.patch.515cf3f0018e@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/515cf3f0018ee05c613ec1cdd9900a1e59ad8dcc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turingdb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
index 6882e1d147e4..1cfd1264093f 100644
--- a/pkgs/by-name/tu/turingdb/package.nix
+++ b/pkgs/by-name/tu/turingdb/package.nix
@@ -145,7 +145,6 @@ turingstdenv.mkDerivation (finalAttrs: {
     mainProgram = "turingdb";
     maintainers = with lib.maintainers; [
       cyrusknopf
-      drupol
       roquess
     ];
   };
