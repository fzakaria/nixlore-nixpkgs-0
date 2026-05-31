From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fwupd: put jcat-tool on path for tests
Date: Sun, 31 May 2026 15:17:57 +0000
Message-ID: <526390.patch.55a6100f0359@nixpkgs.nixlore.dev>
In-Reply-To: <526390@nixpkgs.nixlore.dev>
References: <526390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526390/commits/55a6100f0359a307f28711b8cb74da17559e4a54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 536344fcfb22818e3e46faece30d1bea9008bb5b)
---
 pkgs/by-name/fw/fwupd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 9a6ff382fc2e..1828d32f54cb 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -194,6 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     gi-docgen
     gobject-introspection
+    libjcat.bin
     libxml2
     meson
     ninja
