From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] friction-graphics: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:46 +0000
Message-ID: <557230.patch.9552c3786026@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/9552c3786026135dd929ef8ca399aecff9af7389
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/friction-graphics/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
index 48992d94c809..08e60e07e347 100644
--- a/pkgs/by-name/fr/friction-graphics/package.nix
+++ b/pkgs/by-name/fr/friction-graphics/package.nix
@@ -70,7 +70,6 @@ clangStdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DQSCINTILLA_INCLUDE_DIRS=${libsForQt5.qscintilla}/include"
     "-DQSCINTILLA_LIBRARIES_DIRS=${libsForQt5.qscintilla}/lib/"
     "-DQSCINTILLA_LIBRARIES=${
