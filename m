From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: update home page
Date: Sun, 17 May 2026 13:16:05 +0000
Message-ID: <521255.patch.1d64af5a5a26@nixpkgs.nixlore.dev>
In-Reply-To: <521255@nixpkgs.nixlore.dev>
References: <521255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521255/commits/1d64af5a5a26c5bfa90318013ec6879b9b5eb298
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 9abeddc2226d..c5b93c5c5101 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "System and process monitor written with EFL";
     mainProgram = "evisum";
-    homepage = "https://www.enlightenment.org";
+    homepage = "https://git.enlightenment.org/enlightenment/evisum";
     license = with lib.licenses; [ isc ];
     platforms = lib.platforms.linux;
     teams = [ lib.teams.enlightenment ];
