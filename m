From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-glib: add meta.changelog
Date: Mon, 28 Sep 2026 00:32:33 +0000
Message-ID: <567706.patch.2702d2a3e473@nixpkgs.nixlore.dev>
In-Reply-To: <567706@nixpkgs.nixlore.dev>
References: <567706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567706/commits/2702d2a3e47328ec265d76acec01409406195f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-glib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index 47c6a8e9d374..231d0ab12410 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = { inherit dbus glib; };
 
   meta = {
+    changelog = "https://gitlab.freedesktop.org/dbus/dbus-glib/-/blob/dbus-glib-${finalAttrs.version}/NEWS";
     homepage = "https://dbus.freedesktop.org";
     license = with lib.licenses; [
       afl21
