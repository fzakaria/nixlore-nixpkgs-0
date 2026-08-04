From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matcha-gtk-theme: remove gtk-engine-murrine
Date: Tue, 04 Aug 2026 04:09:41 +0000
Message-ID: <549019.patch.6a513dee3372@nixpkgs.nixlore.dev>
In-Reply-To: <549019@nixpkgs.nixlore.dev>
References: <549019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549019/commits/6a513dee33728cda2e717c9eafd7fd788193e2fe
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha-gtk-theme/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ma/matcha-gtk-theme/package.nix b/pkgs/by-name/ma/matcha-gtk-theme/package.nix
index b23a5b2dde5b..57902363f14c 100644
--- a/pkgs/by-name/ma/matcha-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matcha-gtk-theme/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   gdk-pixbuf,
-  gtk-engine-murrine,
   jdupes,
   librsvg,
   gitUpdater,
@@ -42,10 +41,6 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "light" "dark" ] col
       librsvg
     ];
 
-    propagatedUserEnvPkgs = [
-      gtk-engine-murrine
-    ];
-
     postPatch = ''
       patchShebangs install.sh
     '';
