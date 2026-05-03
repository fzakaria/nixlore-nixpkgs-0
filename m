From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] python3Packages.pg8000: update homepage and changelog
Date: Sun, 03 May 2026 19:00:21 +0000
Message-ID: <516195.patch.d310323eed56@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/d310323eed56dca6dfcd24f9a6507d7f0453cc72
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project moved from Github to Codeberg
---
 pkgs/development/python-modules/pg8000/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pg8000/default.nix b/pkgs/development/python-modules/pg8000/default.nix
index f0cc7a23c6e3..6b384f1fc879 100644
--- a/pkgs/development/python-modules/pg8000/default.nix
+++ b/pkgs/development/python-modules/pg8000/default.nix
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python driver for PostgreSQL";
-    homepage = "https://github.com/tlocke/pg8000";
-    changelog = "https://github.com/tlocke/pg8000#release-notes";
+    homepage = "https://codeberg.org/tlocke/pg8000";
+    changelog = "https://codeberg.org/tlocke/pg8000/src/tag/${version}#release-notes";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.unix;
