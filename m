From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] orthorobot: switch from sha256 to hash
Date: Tue, 17 Nov 2026 21:53:17 +0000
Message-ID: <589647.patch.313ac5fe7c5e@nixpkgs.nixlore.dev>
In-Reply-To: <589647@nixpkgs.nixlore.dev>
References: <589647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589647/commits/313ac5fe7c5ef4b10dd8670bb5b29200bc45e420
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthorobot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index f094197fee1d..84a69bf1f6db 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Stabyourself";
     repo = "orthorobot";
     tag = "v${finalAttrs.version}";
-    sha256 = "1ca6hvd890kxmamsmsfiqzw15ngsvb4lkihjb6kabgmss61a6s5p";
+    hash = "sha256-t2ijgtG6vqWmWRLGScna+tkS+MfR6aqrqn2ChNqGRrE=";
   };
 
   desktopItems = [
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "orthorobot";
       icon = fetchurl {
         url = "https://stabyourself.net/images/screenshots/orthorobot-5.png";
-        sha256 = "13fa4divdqz4vpdij1lcs5kf6w2c4jm3cc9q6bz5h7lkng31jzi6";
+        hash = "sha256-Jn4ZxrOTHlj+MjgxNqokTHDjZtGMBhnb3eTjtmMjyo0=";
       };
       comment = "A perspective based puzzle game, where you flatten the view to move across gaps";
       desktopName = "Orthorobot";
