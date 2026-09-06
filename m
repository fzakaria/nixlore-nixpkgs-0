From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminator: 2.1.5 -> 2.1.6
Date: Sun, 06 Sep 2026 07:45:10 +0000
Message-ID: <560456.patch.243cac63e7c9@nixpkgs.nixlore.dev>
In-Reply-To: <560456@nixpkgs.nixlore.dev>
References: <560456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560456/commits/243cac63e7c9006e49929ad57c8ec0beccfa02cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terminator/package.nix b/pkgs/by-name/te/terminator/package.nix
index cca15ae943dd..7916ebe5043e 100644
--- a/pkgs/by-name/te/terminator/package.nix
+++ b/pkgs/by-name/te/terminator/package.nix
@@ -16,14 +16,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "terminator";
-  version = "2.1.5";
+  version = "2.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gnome-terminator";
     repo = "terminator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RM/7jUWGDV0EdMyMeLsCrvevH+5hZSJVAKmtalxNKG8=";
+    hash = "sha256-U96YPoRxSiF6k2k3J2QFzwodbosQVs3lb/lpf0CToyg=";
   };
 
   nativeBuildInputs = [
