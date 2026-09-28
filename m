From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] evilwm: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:01 +0000
Message-ID: <568021.patch.427cb69286f0@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/427cb69286f0ce8cd1913f141eb5f3da8e6b9f42
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evilwm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evilwm/package.nix b/pkgs/by-name/ev/evilwm/package.nix
index 0aee1d84b74f..60b1b5c7a91f 100644
--- a/pkgs/by-name/ev/evilwm/package.nix
+++ b/pkgs/by-name/ev/evilwm/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "http://www.6809.org.uk/evilwm/";
     description = "Minimalist window manager for the X Window System";
-    license = {
+    license = lib.licenses.mkLicense {
       shortName = "evilwm";
       fullName = "Custom, inherited from aewm and 9wm";
       url = "https://www.6809.org.uk/evilwm/";
