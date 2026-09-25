From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] xfitter: fix homepage
Date: Fri, 25 Sep 2026 22:33:51 +0000
Message-ID: <566989.patch.9a9c413f384b@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/9a9c413f384bcd214e8c396da6ac3615cbeacd83
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfitter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
index 57530ebc6768..d2ec7e879f75 100644
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ b/pkgs/by-name/xf/xfitter/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Open source QCD fit framework designed to extract PDFs and assess the impact of new data";
     license = lib.licenses.gpl3;
-    homepage = "https://www.xfitter.org/xFitter";
+    homepage = "https://gitlab.cern.ch/fitters/xfitter";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
   };
