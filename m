From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_086/100]_fixup!_at-spi2-core:_2.56.2_=E2=86=92_2.57.2?=
Date: Sat, 04 Oct 2025 22:30:10 +0000
Message-ID: <448659.patch.eeb0217e22d8@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/eeb0217e22d8cf41f451338278bd8268118673df
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/at-spi2-core/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 9379f14d53e2..89a99a63ce76 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -12,6 +12,7 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   gsettings-desktop-schemas,
   makeWrapper,
+  python3,
   dbus,
   glib,
   dconf,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     makeWrapper
+    python3
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
