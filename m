From: "Zerodya" <npagliuca2001@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-freeze: 2.1.0 -> 2.2.0
Date: Mon, 26 Oct 2026 13:19:17 +0000
Message-ID: <579215.patch.919ad0b5fff2@nixpkgs.nixlore.dev>
In-Reply-To: <579215@nixpkgs.nixlore.dev>
References: <579215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579215/commits/919ad0b5fff2280f57116d61bbf0bf6ce550289d
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-freeze/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wl/wl-freeze/package.nix b/pkgs/by-name/wl/wl-freeze/package.nix
index 74466397909d..6817f4152ff7 100644
--- a/pkgs/by-name/wl/wl-freeze/package.nix
+++ b/pkgs/by-name/wl/wl-freeze/package.nix
@@ -6,16 +6,15 @@
   installShellFiles,
   jq,
   procps,
-  psmisc,
   libnotify,
   xdotool,
+  xwininfo,
   kdotool,
-  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-freeze";
-  version = "2.1.0";
+  version = "2.2.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -24,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Zerodya";
     repo = "wl-freeze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WY1XB17ARU34dAlU7CqMg3AXVlE0qilXwfGMpYeeiwk=";
+    hash = "sha256-+Sz7uYgnrH4M0cjtyeEIPncjeumbYF50SzHzfi0JG8M=";
   };
 
   dontConfigure = true;
@@ -56,11 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           jq
           procps
-          psmisc
           libnotify
           xdotool
+          xwininfo
           kdotool
-          kdePackages.qttools
         ]
       }
   '';
