From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: 1.0.9 -> 1.0.9-pre
Date: Fri, 04 Dec 2026 21:52:15 +0000
Message-ID: <597681.patch.19ca5ea3db99@nixpkgs.nixlore.dev>
In-Reply-To: <597681@nixpkgs.nixlore.dev>
References: <597681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597681/commits/19ca5ea3db994a67014e17073fd749cdc6cad6ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 08cdf9742135..8558c7b41416 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -104,13 +104,13 @@ let
 
     "primehack" = finalAttrs: {
       pname = "dolphin-emu-primehack";
-      version = "1.0.9";
+      version = "1.0.9-pre";
 
       src = fetchFromGitHub {
         owner = "shiiion";
         repo = "dolphin";
         tag = finalAttrs.version;
-        hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
+        hash = "sha256-d85NkAV9dIUjAX9+OnjNPXX0/RQIEMZztSvOZcTRgRE=";
         fetchSubmodules = true;
         leaveDotGit = true;
         postFetch = ''
