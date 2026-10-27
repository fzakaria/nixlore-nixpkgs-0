From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: 26.04 -> 26.06
Date: Tue, 27 Oct 2026 02:52:48 +0000
Message-ID: <579496.patch.31c29dfc79ed@nixpkgs.nixlore.dev>
In-Reply-To: <579496@nixpkgs.nixlore.dev>
References: <579496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579496/commits/31c29dfc79edc4769725dad898631429b4d24ec3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index d64bec39fdfb..47c8406a36b2 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -46,7 +46,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zz";
-  version = "26.04";
+  version = "26.06";
 
   src = fetchFromGitHub {
     owner = "ip7z";
@@ -54,9 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableUnfree then
-        "sha256-JLLbkrptKzC4UuEaA0X9rXBFPH5v4n6a2jSF2E3yEv8="
+        "sha256-uHLCTqFPJdFG8RwSISiGAwSwNs3xN7tkofqMFlSwc5s="
       else
-        "sha256-DDe8nMgzzciZ+SroHYqaEtOXg/MoT3RYnXvN1YC1Znc=";
+        "sha256-N9NDcem1+lHEusM23oi/XW1QTNRvCDsMiYZXReYE7k4=";
     # remove the unRAR related code from the src drv
     # > the license requires that you agree to these use restrictions,
     # > or you must remove the software (source and binary) from your hard disks
