From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: 26.02 -> 26.03
Date: Wed, 23 Sep 2026 10:13:42 +0000
Message-ID: <566131.patch.46be83aa1525@nixpkgs.nixlore.dev>
In-Reply-To: <566131@nixpkgs.nixlore.dev>
References: <566131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566131/commits/46be83aa1525d141604b88324fa433ff3df13674
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index 5c087e4600d4..6a5e180bb634 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -45,7 +45,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "7zz";
-  version = "26.02";
+  version = "26.03";
 
   src = fetchFromGitHub {
     owner = "ip7z";
@@ -53,9 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableUnfree then
-        "sha256-MmnsCM4guQ5DuWDE5MslI8QIIbkUtZnddVPgAuCRWQU="
+        "sha256-HuiF/kKfkNA14P/YTrCds7QDXXEKmilME9Z3c/Ft0DE="
       else
-        "sha256-prKxsT7y7iHbzduM+xqz1yQMEbJ8IjnsmafzC2mOwr4=";
+        "sha256-KN/ihcDAbPzHkfP6C9QiZrgXMDO5X3og7xryg9ml7Cc=";
     # remove the unRAR related code from the src drv
     # > the license requires that you agree to these use restrictions,
     # > or you must remove the software (source and binary) from your hard disks
