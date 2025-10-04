From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] deco: fix meta.license
Date: Sat, 04 Oct 2025 14:58:55 +0000
Message-ID: <448555.patch.ce05be394f43@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/ce05be394f43ee79ed3e60d843600971e17a183a
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deco/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
index c6fbf6b5a1c7..4c5d044bc734 100644
--- a/pkgs/by-name/de/deco/package.nix
+++ b/pkgs/by-name/de/deco/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/vedatechnologiesinc/deco";
     description = "Simple root image setter";
-    license = lib.licenses.mit;
+    license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "deco";
