From: "David Lynch" <98290029+coillteoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lang: GPL3+->LGPL3+
Date: Tue, 03 Feb 2026 13:01:28 +0000
Message-ID: <486555.patch.4f2dcfa66f31@nixpkgs.nixlore.dev>
In-Reply-To: <486555@nixpkgs.nixlore.dev>
References: <486555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486555/commits/4f2dcfa66f31908922c8876d228504b7376b172e
X-GitHub-Login: coillteoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index a704fbd47fa1..54150236ed92 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Programming language compiled to bash";
     homepage = "https://amber-lang.com";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.lgpl3Plus;
     mainProgram = "amber";
     maintainers = with lib.maintainers; [
       cafkafk
