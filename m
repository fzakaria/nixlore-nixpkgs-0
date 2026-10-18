From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setxkbmap: enable structuredAttrs
Date: Sun, 18 Oct 2026 12:22:09 +0000
Message-ID: <575590.patch.c4d02334444f@nixpkgs.nixlore.dev>
In-Reply-To: <575590@nixpkgs.nixlore.dev>
References: <575590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575590/commits/c4d02334444f97dea730ec87ae0019deb7c52f51
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setxkbmap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
index 0b487e787508..4e06324a4c74 100644
--- a/pkgs/by-name/se/setxkbmap/package.nix
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=setxkbmap-(.*)" ]; };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Set keymaps, layouts, and options via the X Keyboard Extension (XKB)";
     longDescription = ''
