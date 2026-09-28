From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbus-glib: 0.114 -> 0.116
Date: Mon, 28 Sep 2026 00:32:32 +0000
Message-ID: <567706.patch.2fb858de50ba@nixpkgs.nixlore.dev>
In-Reply-To: <567706@nixpkgs.nixlore.dev>
References: <567706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567706/commits/2fb858de50ba9033a1d9ec9a0a9d4ebff413728a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-glib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index 448d235091dc..47c6a8e9d374 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbus-glib";
-  version = "0.114";
+  version = "0.116";
 
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus-glib/dbus-glib-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-wJxcCFsqDjkbjufXg6HWP+RE6WcXzBgU1htej8KCenw=";
+    sha256 = "sha256-4/PUSH4og4AHcO1Yme0RG9xLpwVq80olXExGrYokhvM=";
   };
 
   outputs = [
