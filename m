From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove sheenobu due to inactivity
Date: Thu, 20 Nov 2025 15:06:42 +0000
Message-ID: <463505.patch.08506e2ecda8@nixpkgs.nixlore.dev>
In-Reply-To: <463505@nixpkgs.nixlore.dev>
References: <463505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463505/commits/08506e2ecda804be483823f6c63ad02e222372a3
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No PRs since July 2021 and does not appear to be part of the NixOS
GitHub organization anymore.
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/by-name/fr/freeradius/package.nix        | 4 +---
 pkgs/by-name/li/libcollectdclient/package.nix | 5 +----
 pkgs/by-name/si/sipsak/package.nix            | 2 +-
 pkgs/by-name/sp/spotify/linux.nix             | 1 -
 pkgs/development/tools/minizinc/default.nix   | 2 +-
 6 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0d022c7f1dfa..457d01441917 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23849,12 +23849,6 @@
     githubId = 6292;
     name = "Andrey Petrov";
   };
-  sheenobu = {
-    email = "sheena.artrip@gmail.com";
-    github = "sheenobu";
-    githubId = 1443459;
-    name = "Sheena Artrip";
-  };
   sheepforce = {
     email = "phillip.seeber@googlemail.com";
     github = "sheepforce";
diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
index bb8e8f792c81..a4cc5ac151ab 100644
--- a/pkgs/by-name/fr/freeradius/package.nix
+++ b/pkgs/by-name/fr/freeradius/package.nix
@@ -105,9 +105,7 @@ stdenv.mkDerivation rec {
     homepage = "https://freeradius.org/";
     description = "Modular, high performance free RADIUS suite";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      sheenobu
-    ];
+    maintainers = [ ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/by-name/li/libcollectdclient/package.nix b/pkgs/by-name/li/libcollectdclient/package.nix
index 0d0dac4367b1..75c5c5f190f9 100644
--- a/pkgs/by-name/li/libcollectdclient/package.nix
+++ b/pkgs/by-name/li/libcollectdclient/package.nix
@@ -18,9 +18,6 @@ collectd.overrideAttrs (prevAttrs: {
     homepage = "https://collectd.org";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      sheenobu
-      bjornfor
-    ];
+    maintainers = with lib.maintainers; [ bjornfor ];
   };
 })
diff --git a/pkgs/by-name/si/sipsak/package.nix b/pkgs/by-name/si/sipsak/package.nix
index 218dba28b369..f88bd5df1c1a 100644
--- a/pkgs/by-name/si/sipsak/package.nix
+++ b/pkgs/by-name/si/sipsak/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sipwise/sipsak";
     description = "SIP Swiss army knife";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ sheenobu ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
     mainProgram = "sipsak";
   };
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index d9d0e807f3fc..69766e25c59c 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -232,7 +232,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = meta // {
     maintainers = with lib.maintainers; [
       ftrvxmtrx
-      sheenobu
       timokau
       ma27
     ];
diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
index d055b8bf4a38..9c968bac87dd 100644
--- a/pkgs/development/tools/minizinc/default.nix
+++ b/pkgs/development/tools/minizinc/default.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.mpl20;
     platforms = platforms.unix;
-    maintainers = [ maintainers.sheenobu ];
+    maintainers = [ ];
   };
 })
