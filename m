From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.variplex: fix build
Date: Tue, 08 Dec 2026 09:42:16 +0000
Message-ID: <599143.patch.92ea3a7ac40d@nixpkgs.nixlore.dev>
In-Reply-To: <599143@nixpkgs.nixlore.dev>
References: <599143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599143/commits/92ea3a7ac40d17ba38639e9138c9aec7512e7170
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..765af3d358c8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1961,6 +1961,7 @@ let
     ];
     uqsa = [ pkgs.gsl ];
     vapour = [ pkgs.proj ];
+    variplex = [ pkgs.zlib ];
     vcfR = with pkgs; [ zlib ];
     vcfppR = with pkgs; [
       bzip2
