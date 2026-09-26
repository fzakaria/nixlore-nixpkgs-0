From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] ssdeep: fix homepage
Date: Sat, 26 Sep 2026 10:20:32 +0000
Message-ID: <567133.patch.f3f379d4583e@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/f3f379d4583ee5468e386ac0b02c690d1eaf32a4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssdeep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ssdeep/package.nix b/pkgs/by-name/ss/ssdeep/package.nix
index 00f7c0e87487..c30f3ed87a05 100644
--- a/pkgs/by-name/ss/ssdeep/package.nix
+++ b/pkgs/by-name/ss/ssdeep/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Program for calculating fuzzy hashes";
     mainProgram = "ssdeep";
-    homepage = "http://www.ssdeep.sf.net";
+    homepage = "https://ssdeep-project.github.io/ssdeep/index.html";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.thoughtpolice ];
