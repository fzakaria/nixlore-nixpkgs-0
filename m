From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lulu: 4.5.1 -> 4.5.4
Date: Tue, 27 Oct 2026 20:25:06 +0000
Message-ID: <579780.patch.d5c14a1cf1e9@nixpkgs.nixlore.dev>
In-Reply-To: <579780@nixpkgs.nixlore.dev>
References: <579780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579780/commits/d5c14a1cf1e9f4ec576900d9eb79725784ea5c40
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/lu/lulu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lulu/package.nix b/pkgs/by-name/lu/lulu/package.nix
index ed3ec27d359a..302d4a261543 100644
--- a/pkgs/by-name/lu/lulu/package.nix
+++ b/pkgs/by-name/lu/lulu/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lulu";
-  version = "4.5.1";
+  version = "4.5.4";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/objective-see/LuLu/releases/download/v${finalAttrs.version}/LuLu_${finalAttrs.version}.dmg";
-    hash = "sha256-mPTTQn9Mb8z5aA/tIoeb6Qpa6B6A64YWwddYdVtrtiQ=";
+    hash = "sha256-jhkYA/YcVkuHgP8QDbM0aff4lP4cvPoduL704BfFIQ8=";
   };
 
   nativeBuildInputs = [ undmg ];
