From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rename: 1.11 -> 1.16.3
Date: Sun, 07 Sep 2025 13:09:54 +0000
Message-ID: <440929.patch.33367d9e6c3a@nixpkgs.nixlore.dev>
In-Reply-To: <440929@nixpkgs.nixlore.dev>
References: <440929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440929/commits/33367d9e6c3a6a6cd4e6445820499ef27ae70d1c
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rename/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rename/package.nix b/pkgs/by-name/re/rename/package.nix
index a14365c764e7..38aa50b2028d 100644
--- a/pkgs/by-name/re/rename/package.nix
+++ b/pkgs/by-name/re/rename/package.nix
@@ -6,13 +6,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "rename";
-  version = "1.11";
+  version = "1.16.3";
   outputs = [ "out" ];
   src = fetchFromGitHub {
     owner = "pstray";
     repo = "rename";
     rev = "v${version}";
-    sha256 = "SK6wS3IxjCftuDiiZU27TFnn9GVd137zmzvGH88cNLI=";
+    sha256 = "KQsBO94fsa4CbTHNyJxOD96AwUfKNLa9p44odlNgQao=";
   };
   meta = with lib; {
     description = "Rename files according to a Perl rewrite expression";
@@ -20,6 +20,7 @@ perlPackages.buildPerlPackage rec {
     maintainers = with maintainers; [
       mkg
       cyplo
+      cfouche
     ];
     license = with licenses; [ gpl1Plus ];
     mainProgram = "rename";
