From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nethack: make use of lib.licenses
Date: Sat, 04 Oct 2025 14:58:45 +0000
Message-ID: <448555.patch.1e89b667f0dd@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/1e89b667f0dd6d2d27ab132b9cb09888fe16f241
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index b3fb1efed080..14ebff5c65bf 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -231,7 +231,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Rogue-like game";
     homepage = "http://nethack.org/";
-    license = "nethack";
+    license = lib.licenses.ngpl;
     platforms = if x11Mode then platforms.linux else platforms.unix;
     maintainers = [ ];
     mainProgram = "nethack";
