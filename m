From: "Hugh Mandalidis" <mandalidis.hugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bespokesynth: remove unused pcre dependency
Date: Sun, 25 Jan 2026 01:44:22 +0000
Message-ID: <483529.patch.4db7700db36b@nixpkgs.nixlore.dev>
In-Reply-To: <483529@nixpkgs.nixlore.dev>
References: <483529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483529/commits/4db7700db36bcd5b8f6254ced9cfdd2453eae9ca
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bespokesynth/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index ee2b22f4817f..fb8395362b05 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -30,7 +30,6 @@
   webkitgtk_4_1,
   python3,
   curl,
-  pcre,
   mount,
   zenity,
   # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
@@ -117,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     xcbutilkeysyms
     xcb-util-cursor
-    pcre
     mount
   ];
 
