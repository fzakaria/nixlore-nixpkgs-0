From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gwyddion: categorize arguments
Date: Thu, 12 Nov 2026 11:09:16 +0000
Message-ID: <587132.patch.3c41ed487f39@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/3c41ed487f39511d1773aaef952c91d580b01ad7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwyddion/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 96c6a6036df1..67a1b11fd451 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -2,10 +2,14 @@
   lib,
   stdenv,
   fetchurl,
-  gtk2,
+
+  # nativeBuildInputs
   pkg-config,
-  fftw,
   file,
+
+  # buildInputs
+  gtk2,
+  fftw,
   openexrSupport ? true,
   openexr,
   libzipSupport ? true,
