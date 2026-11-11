From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aesfix: update homepage to archive.org
Date: Wed, 11 Nov 2026 10:18:08 +0000
Message-ID: <586664.patch.dc9a9a752758@nixpkgs.nixlore.dev>
In-Reply-To: <586664@nixpkgs.nixlore.dev>
References: <586664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586664/commits/dc9a9a7527582a4e6b68905a5068bdd786bcbeda
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aesfix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aesfix/package.nix b/pkgs/by-name/ae/aesfix/package.nix
index 5c0a7dd3b315..c64354dbd089 100644
--- a/pkgs/by-name/ae/aesfix/package.nix
+++ b/pkgs/by-name/ae/aesfix/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Correct bit errors in an AES key schedules";
     mainProgram = "aesfix";
-    homepage = "https://citp.princeton.edu/our-work/memory/";
+    homepage = "https://web.archive.org/web/20260828170444/https://citp.princeton.edu/our-work/memory/";
     maintainers = with lib.maintainers; [ fedx-sudo ];
     license = lib.licenses.bsd3;
   };
