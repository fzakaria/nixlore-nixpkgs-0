From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: define main program
Date: Thu, 09 Oct 2025 14:39:09 +0000
Message-ID: <450325.patch.9f80ef43207a@nixpkgs.nixlore.dev>
In-Reply-To: <450325@nixpkgs.nixlore.dev>
References: <450325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450325/commits/9f80ef43207a4954060f40fb5bd20afffbf95906
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.getExe complains, and I think she's right.
---
 pkgs/applications/science/math/R/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 89e3890c2379..b39a005bfbd1 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -218,6 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     homepage = "http://www.r-project.org/";
     description = "Free software environment for statistical computing and graphics";
+    mainProgram = "R";
     license = licenses.gpl2Plus;
 
     longDescription = ''
