From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: 158.0.8127.107 -> 159.0.8154.58
Date: Tue, 08 Dec 2026 22:50:27 +0000
Message-ID: <599617.patch.5a86767a4f64@nixpkgs.nixlore.dev>
In-Reply-To: <599617@nixpkgs.nixlore.dev>
References: <599617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599617/commits/5a86767a4f644b41c95a121b852c03b05f595319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92c919d7e8a9f4b4bd51f7d473422df437cffc4a)
---
 pkgs/by-name/go/google-chrome/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index a65238a89869..5312fa88113c 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -180,7 +180,7 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.8127.107";
+    version = "159.0.8154.58";
 
     src =
       let
@@ -195,8 +195,8 @@ let
         url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.version}-1_${debArch}.deb";
         hash =
           {
-            amd64 = "sha256-+tgkZAzyLDDQEHlS5PpyXaMH4knjQB/85nEG6SKdbHg=";
-            arm64 = "sha256-Uhm5OuVnyMzE6AYm0cX5WRRyIsrulhuO+mvS9g8bn6U=";
+            amd64 = "sha256-WrnZPzqEorHZtfQO8FYaX2eiQsBzmIBUZU+Xui+pjpo=";
+            arm64 = "sha256-OJA5pk/mDGBHEjdnaHbRRtE9j/LcEEW8O+tZjqKzYm4=";
           }
           .${debArch};
       };
@@ -306,11 +306,11 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "158.0.8127.108";
+    version = "159.0.8154.59";
 
     src = fetchurl {
-      url = "https://dl.google.com/release2/chrome/hgdum6wvjrbdpjcppwtitxcori_158.0.8127.108/GoogleChrome-158.0.8127.108.dmg";
-      hash = "sha256-Ql97XQGyOxpEY+C1c5M8GIY/gpg/TpgE4xp8NaxWi7g=";
+      url = "https://dl.google.com/release2/chrome/acsnmcfjbwohrn4nfhkyvfjnlwza_159.0.8154.59/GoogleChrome-159.0.8154.59.dmg";
+      hash = "sha256-CDsP0zUl3LxaaV2jFcvoNYZ5jaboB3lUfceipgHahko=";
     };
 
     dontPatch = true;
