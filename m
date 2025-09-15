From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmenu-rs: Fix build failure
Date: Mon, 15 Sep 2025 21:02:56 +0000
Message-ID: <443265.patch.403ef9abb3e9@nixpkgs.nixlore.dev>
In-Reply-To: <443265@nixpkgs.nixlore.dev>
References: <443265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443265/commits/403ef9abb3e984661c2778198cca830e902e47c8
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
index 7ba8db6c7b45..cb1b5dcb97e5 100644
--- a/pkgs/by-name/dm/dmenu-rs/package.nix
+++ b/pkgs/by-name/dm/dmenu-rs/package.nix
@@ -15,6 +15,7 @@
   fontconfig,
   libXft,
   libXinerama,
+  libxcb,
   aspell,
   xclip,
   xdg-utils,
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
     fontconfig
     libXft
     libXinerama
+    libxcb
   ]
   ++ lib.optionals enablePlugins [
     aspell
