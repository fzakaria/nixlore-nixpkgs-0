From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-server: 21.1.24 -> 21.1.25
Date: Sun, 18 Oct 2026 08:25:57 +0000
Message-ID: <575526.patch.02e6d0b19c1c@nixpkgs.nixlore.dev>
In-Reply-To: <575526@nixpkgs.nixlore.dev>
References: <575526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575526/commits/02e6d0b19c1ccc3bca30fe9f940701bbce04bd61
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-88812, CVE-2026-93515, CVE-2026-93516, CVE-2026-93517,
CVE-2026-93518, CVE-2026-93519, CVE-2026-93520, CVE-2026-93521,
CVE-2026-93522, CVE-2026-93523 and CVE-2026-93524.

https://lists.x.org/archives/xorg-announce/2026-October/003748.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xo/xorg-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 3cfd2b124c1a..a61c14379693 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
   # necessary, these can be moved out of lockstep in order to merge updates
   # quickly.
-  version = "21.1.24";
+  version = "21.1.25";
 
   outputs = [
     "out"
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xorg-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Gk6zbKZcw7G5NlZtZ3qXhuE8Ec1YBulRrFXz9c45hK8=";
+    hash = "sha256-atTjx7WaMJsyyS5cFc4SZxEPnhPxrHjaYjYaYo2hoOs=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
