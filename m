From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fwupd: put jcat-tool on path for tests
Date: Sat, 25 Apr 2026 13:13:03 +0000
Message-ID: <513368.patch.536344fcfb22@nixpkgs.nixlore.dev>
In-Reply-To: <513368@nixpkgs.nixlore.dev>
References: <513368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513368/commits/536344fcfb22818e3e46faece30d1bea9008bb5b
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
