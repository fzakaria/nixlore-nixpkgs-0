From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] getopt: update homepage
Date: Fri, 21 Aug 2026 16:31:24 +0000
Message-ID: <555130.patch.0d8b0650f84c@nixpkgs.nixlore.dev>
In-Reply-To: <555130@nixpkgs.nixlore.dev>
References: <555130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555130/commits/0d8b0650f84cc846e6c16c5f6b4179ba7995212e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getopt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
index d70af96429d5..110164193521 100644
--- a/pkgs/by-name/ge/getopt/package.nix
+++ b/pkgs/by-name/ge/getopt/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     platforms = lib.platforms.unix;
-    homepage = "http://frodo.looijaard.name/project/getopt";
+    homepage = "https://frodo.looijaard.name/project/getopt";
     description = "Parses command-line arguments from shell scripts";
     mainProgram = "getopt";
     license = lib.licenses.gpl2Plus;
