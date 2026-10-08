From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _7zz: specify meta.changelog
Date: Thu, 08 Oct 2026 22:04:12 +0000
Message-ID: <571892.patch.d09bbc2cf496@nixpkgs.nixlore.dev>
In-Reply-To: <571892@nixpkgs.nixlore.dev>
References: <571892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571892/commits/d09bbc2cf49643d59c0e564d57bfec4050a3f0a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f814b595e8b0c1f9627b3586fecacae1e19a0174)
---
 pkgs/by-name/_7/_7zz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index 5b8bbeeffb48..b62d9fa8012d 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -159,6 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Command line version of the 7-Zip archiver utility";
     homepage = "https://7-zip.org";
+    changelog = "https://7-zip.org/history.txt";
     license =
       with lib.licenses;
       # 7zip code is largely lgpl2Plus
