From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] soil: remove homepage
Date: Fri, 25 Sep 2026 21:51:06 +0000
Message-ID: <566973.patch.7f65da65a9bf@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/7f65da65a9bf9b6e0de5c34d9c90fb3a2a83a6c0
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soil/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/soil/package.nix b/pkgs/by-name/so/soil/package.nix
index 603665d3a364..9995d678eb18 100644
--- a/pkgs/by-name/so/soil/package.nix
+++ b/pkgs/by-name/so/soil/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation {
       SOIL is a tiny C library used primarily for uploading textures
       into OpenGL.
     '';
-    homepage = "https://www.lonesock.net/soil.html";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ r-burns ];
