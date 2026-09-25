From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] ninka: fix homepage
Date: Fri, 25 Sep 2026 22:34:10 +0000
Message-ID: <566990.patch.e88528de4c8c@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/e88528de4c8c39fbc0db23a51d77545333ab7daa
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ninka/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/ninka/package.nix b/pkgs/by-name/ni/ninka/package.nix
index 8af94d092272..4e3564294074 100644
--- a/pkgs/by-name/ni/ninka/package.nix
+++ b/pkgs/by-name/ni/ninka/package.nix
@@ -40,7 +40,7 @@ perlPackages.buildPerlPackage {
   meta = {
     description = "Sentence based license detector";
     mainProgram = "ninka";
-    homepage = "http://ninka.turingmachine.org/";
+    homepage = "https://github.com/dmgerman/ninka";
     license = lib.licenses.gpl2;
     maintainers = [ ];
     platforms = lib.platforms.all;
