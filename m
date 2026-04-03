From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goldberg-emu: switch from rev to tag
Date: Fri, 03 Apr 2026 13:34:48 +0000
Message-ID: <506306.patch.adbbd1227253@nixpkgs.nixlore.dev>
In-Reply-To: <506306@nixpkgs.nixlore.dev>
References: <506306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506306/commits/adbbd1227253bb23e45a8097b4cb9b72a1e75fc5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldberg-emu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goldberg-emu/package.nix b/pkgs/by-name/go/goldberg-emu/package.nix
index 3fce293aa86f..97b43cb62644 100644
--- a/pkgs/by-name/go/goldberg-emu/package.nix
+++ b/pkgs/by-name/go/goldberg-emu/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     owner = "mr_goldberg";
     repo = "goldberg_emulator";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-goOgMNjtDmIKOAv9sZwnPOY0WqTN90LFJ5iEp3Vkzog=";
   };
 
