From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] at-spi2-core: enable structuredAttrs
Date: Fri, 20 Nov 2026 13:51:06 +0000
Message-ID: <590868.patch.cdf7ffaf598f@nixpkgs.nixlore.dev>
In-Reply-To: <590868@nixpkgs.nixlore.dev>
References: <590868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590868/commits/cdf7ffaf598f3a2af06766edc29fe1ffeec78a4b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/at-spi2-core/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 3ef70be93eb3..4896a4326239 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -124,6 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "$out/libexec/at-spi-bus-launcher" "''${busLauncherWrapperArgs[@]}"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Assistive Technology Service Provider Interface protocol definitions and daemon for D-Bus";
     homepage = "https://gitlab.gnome.org/GNOME/at-spi2-core";
