From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lufus: repository moved
Date: Fri, 08 May 2026 15:11:01 +0000
Message-ID: <518104.patch.f368e836d0aa@nixpkgs.nixlore.dev>
In-Reply-To: <518104@nixpkgs.nixlore.dev>
References: <518104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518104/commits/f368e836d0aa5f063cf344e47e83617b6a493d69
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index de064128430f..49bc9654bf62 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -11,7 +11,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
   version = "1.0.0b1.1";
 
   src = fetchFromGitHub {
-    owner = "Hog185";
+    owner = "Hogjects";
     repo = "Lufus";
     tag = "v${finalAttrs.version}";
     sha256 = "sha256-3i0CnhGvLTXutz8CQoH5q4PwZ23lAwnUo8H5TRJx+KE=";
@@ -65,7 +65,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "A rufus clone written in py and designed to work with linux";
-    homepage = "https://github.com/Hog185/Lufus";
+    homepage = "https://github.com/Hogjects/Lufus";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Simon-Weij ];
     platforms = lib.platforms.linux;
