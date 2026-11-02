From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mako: changed systemdMinimal to systemdLibs
Date: Mon, 02 Nov 2026 18:23:14 +0000
Message-ID: <582343.patch.0304eed88d27@nixpkgs.nixlore.dev>
In-Reply-To: <582343@nixpkgs.nixlore.dev>
References: <582343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582343/commits/0304eed88d2790107d0eb375ca882ff0a5b028ef
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mako/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index 25712d8b068b..9c4c30e38643 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   scdoc,
-  systemdMinimal,
+  systemdLibs,
   basu,
   elogind,
   pango,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     wayland
   ]
-  ++ lib.optional (busProvider == "libsystemd") systemdMinimal
+  ++ lib.optional (busProvider == "libsystemd") systemdLibs
   ++ lib.optional (busProvider == "libelogind") elogind
   ++ lib.optional (busProvider == "basu") basu;
 
