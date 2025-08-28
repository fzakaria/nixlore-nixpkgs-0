From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] font-{cronyx-cyrillic,{isas,micro}-misc,misc-{cyrillic,ethiopic}}: move font from $out/lib to $out/share
Date: Thu, 28 Aug 2025 20:16:23 +0000
Message-ID: <438017.patch.1f3e600d3c53@nixpkgs.nixlore.dev>
In-Reply-To: <438017@nixpkgs.nixlore.dev>
References: <438017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438017/commits/1f3e600d3c53582d446b93c72533462b343aec63
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-cronyx-cyrillic/package.nix | 2 --
 pkgs/by-name/fo/font-isas-misc/package.nix       | 2 --
 pkgs/by-name/fo/font-micro-misc/package.nix      | 2 --
 pkgs/by-name/fo/font-misc-cyrillic/package.nix   | 2 --
 pkgs/by-name/fo/font-misc-ethiopic/package.nix   | 2 --
 5 files changed, 10 deletions(-)

diff --git a/pkgs/by-name/fo/font-cronyx-cyrillic/package.nix b/pkgs/by-name/fo/font-cronyx-cyrillic/package.nix
index 449f10bc3ae1..ebc6e229669d 100644
--- a/pkgs/by-name/fo/font-cronyx-cyrillic/package.nix
+++ b/pkgs/by-name/fo/font-cronyx-cyrillic/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-isas-misc/package.nix b/pkgs/by-name/fo/font-isas-misc/package.nix
index e098e7d3857d..d58c4fed6b00 100644
--- a/pkgs/by-name/fo/font-isas-misc/package.nix
+++ b/pkgs/by-name/fo/font-isas-misc/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-micro-misc/package.nix b/pkgs/by-name/fo/font-micro-misc/package.nix
index 411250811322..4a11aa3d5bdf 100644
--- a/pkgs/by-name/fo/font-micro-misc/package.nix
+++ b/pkgs/by-name/fo/font-micro-misc/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-misc-cyrillic/package.nix b/pkgs/by-name/fo/font-misc-cyrillic/package.nix
index 2fa83f37b94f..491326daf9c7 100644
--- a/pkgs/by-name/fo/font-misc-cyrillic/package.nix
+++ b/pkgs/by-name/fo/font-misc-cyrillic/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-misc-ethiopic/package.nix b/pkgs/by-name/fo/font-misc-ethiopic/package.nix
index 90c7b4afb63d..863e1cc39045 100644
--- a/pkgs/by-name/fo/font-misc-ethiopic/package.nix
+++ b/pkgs/by-name/fo/font-misc-ethiopic/package.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ mkfontscale ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
