From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: 158.0.8127.88 -> 158.0.8127.107
Date: Tue, 01 Dec 2026 21:49:05 +0000
Message-ID: <596296.patch.b1af9863ba97@nixpkgs.nixlore.dev>
In-Reply-To: <596296@nixpkgs.nixlore.dev>
References: <596296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596296/commits/b1af9863ba972d4f56c50de4709d0e8808483dde
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 1f3e95319ad9..dd9722814a74 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -181,7 +181,7 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.8127.88";
+    version = "158.0.8127.107";
 
     src =
       let
@@ -196,8 +196,8 @@ let
         url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.version}-1_${debArch}.deb";
         hash =
           {
-            amd64 = "sha256-play2wCoy38ToddU9qrZH4QBSQZFLG37fz6tkwNdoDs=";
-            arm64 = "sha256-bHQ5mBJAun+wXDU0tKo+oxBM44jzAMK732aIT4xVQJg=";
+            amd64 = "sha256-+tgkZAzyLDDQEHlS5PpyXaMH4knjQB/85nEG6SKdbHg=";
+            arm64 = "sha256-Uhm5OuVnyMzE6AYm0cX5WRRyIsrulhuO+mvS9g8bn6U=";
           }
           .${debArch};
       };
@@ -310,11 +310,11 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.8127.89";
+    version = "158.0.8127.108";
 
     src = fetchurl {
-      url = "https://dl.google.com/release2/chrome/adgy6ceswc76i2cvcaufmkulok6q_158.0.8127.89/GoogleChrome-158.0.8127.89.dmg";
-      hash = "sha256-9UQmEz4D6pv439LQ+SJiZfuil03dwm6L+ZzyiQ3mgh4=";
+      url = "https://dl.google.com/release2/chrome/hgdum6wvjrbdpjcppwtitxcori_158.0.8127.108/GoogleChrome-158.0.8127.108.dmg";
+      hash = "sha256-Ql97XQGyOxpEY+C1c5M8GIY/gpg/TpgE4xp8NaxWi7g=";
     };
 
     dontPatch = true;
