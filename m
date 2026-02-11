From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convfont: fix license
Date: Wed, 11 Feb 2026 18:37:29 +0000
Message-ID: <489498.patch.15eb03bc9fde@nixpkgs.nixlore.dev>
In-Reply-To: <489498@nixpkgs.nixlore.dev>
References: <489498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489498/commits/15eb03bc9fdeec144cf693d8d0351aae50f82909
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convfont/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convfont/package.nix b/pkgs/by-name/co/convfont/package.nix
index 3db04468e74f..8687c4bb0d67 100644
--- a/pkgs/by-name/co/convfont/package.nix
+++ b/pkgs/by-name/co/convfont/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Converts font for use with FontLibC";
     homepage = "https://github.com/drdnar/convfont";
-    license = lib.licenses.unfree;
+    license = lib.licenses.wtfpl;
     maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "convfont";
