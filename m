From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu: 2609b -> 2609
Date: Tue, 17 Nov 2026 16:02:58 +0000
Message-ID: <589565.patch.03aa32d37aff@nixpkgs.nixlore.dev>
In-Reply-To: <589565@nixpkgs.nixlore.dev>
References: <589565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589565/commits/03aa32d37aff134f125794efba7ea5caabe4abcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index acff57856602..c904cb1afc89 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -61,13 +61,13 @@ let
   variantTable = {
     "normal" = finalAttrs: {
       pname = "dolphin-emu";
-      version = "2609b"; # Please backport to stable for netplay compat
+      version = "2609"; # Please backport to stable for netplay compat
 
       src = fetchFromGitHub {
         owner = "dolphin-emu";
         repo = "dolphin";
         tag = finalAttrs.version;
-        hash = "sha256-7e9wjc0+B25qDKzILz18z0cMMdUczRUDvsh8mKLAM2c=";
+        hash = "sha256-mylUTwDBIOIdGKCdA64RSqioTVc9f6oTP5WHAVtkH9w=";
         fetchSubmodules = true;
         leaveDotGit = true;
         postFetch = ''
