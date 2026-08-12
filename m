From: "Zerodya" <npagliuca2001@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-freeze: 2.0.2 -> 2.1.0
Date: Wed, 12 Aug 2026 21:48:59 +0000
Message-ID: <552044.patch.d9de145969d5@nixpkgs.nixlore.dev>
In-Reply-To: <552044@nixpkgs.nixlore.dev>
References: <552044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552044/commits/d9de145969d5888271125053ab3a6066f1af9616
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-freeze/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-freeze/package.nix b/pkgs/by-name/wl/wl-freeze/package.nix
index e9dfdae1bb96..74466397909d 100644
--- a/pkgs/by-name/wl/wl-freeze/package.nix
+++ b/pkgs/by-name/wl/wl-freeze/package.nix
@@ -8,11 +8,14 @@
   procps,
   psmisc,
   libnotify,
+  xdotool,
+  kdotool,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-freeze";
-  version = "2.0.2";
+  version = "2.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Zerodya";
     repo = "wl-freeze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-miyDiUN86Zy9RfVm1MefKrYihX4+bFv6Jr4Cl4GzGz8=";
+    hash = "sha256-WY1XB17ARU34dAlU7CqMg3AXVlE0qilXwfGMpYeeiwk=";
   };
 
   dontConfigure = true;
@@ -55,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
           procps
           psmisc
           libnotify
+          xdotool
+          kdotool
+          kdePackages.qttools
         ]
       }
   '';
