From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] love: remove unnecessary xorg dependencies that may cause CI evaluation issues
Date: Fri, 26 Sep 2025 09:32:59 +0000
Message-ID: <446288.patch.b86a5eddfeb4@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/b86a5eddfeb4c2decc90c6679691cbc5c1d1918f
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 4f32d6e04ca5..bfca26c4ba99 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -58,10 +58,6 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.isLinux [
     mesa
     xorg.libX11
-    xorg.libXext
-    xorg.libXrandr
-    xorg.libXi
-    xorg.libXcursor
   ];
 
   cmakeFlags = [
