From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subtitleeditor: update URL
Date: Mon, 13 Oct 2025 01:48:04 +0000
Message-ID: <451524.patch.e3d8bbfca514@nixpkgs.nixlore.dev>
In-Reply-To: <451524@nixpkgs.nixlore.dev>
References: <451524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451524/commits/e3d8bbfca514053007127db6dee1694bdc46e6e6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository was moved, GitHub redirects.
---
 pkgs/by-name/su/subtitleeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index eb4d1b777bb1..b2cf3e5b4da8 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   version = "unstable-2019-11-30";
 
   src = fetchFromGitHub {
-    owner = "kitone";
+    owner = "subtitleeditor";
     repo = "subtitleeditor";
     rev = "4c215f4cff4483c44361a2f1d45efc4c6670787f";
     sha256 = "sha256-1Q1nd3GJ6iDGQv4SM2S1ehVW6kPdbqTn8KTtTb0obiQ=";
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
       and refine existing subtitle. This program also shows sound waves, which
       makes it easier to synchronise subtitles to voices.
     '';
-    homepage = "http://kitone.github.io/subtitleeditor/";
+    homepage = "https://subtitleeditor.github.io/subtitleeditor/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.plcplc ];
