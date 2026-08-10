From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] osdlyrics: drop libappindicator-gtk2 support
Date: Mon, 10 Aug 2026 20:34:28 +0000
Message-ID: <551259.patch.17c85b46d098@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/17c85b46d098b21db001fadc2de829bdbb1ae9a0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is optional upstream: https://github.com/osdlyrics/osdlyrics/blob/9b03e55d1f272146947a2852f46cdb8998539fc3/configure.ac#L126.
the package is being removed from Nixpkgs since it requires GTK 2.
---
 pkgs/by-name/os/osdlyrics/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/os/osdlyrics/package.nix b/pkgs/by-name/os/osdlyrics/package.nix
index 053898c30cf1..02ddc77ee7a3 100644
--- a/pkgs/by-name/os/osdlyrics/package.nix
+++ b/pkgs/by-name/os/osdlyrics/package.nix
@@ -12,7 +12,6 @@
   glib,
   gtk2,
   dbus-glib,
-  libappindicator-gtk2,
   libnotify,
   python3,
   runtimeShell,
@@ -41,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk2
     dbus-glib
-    libappindicator-gtk2
     libnotify
     python3.pkgs.wrapPython
     (python3.withPackages (
