From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop HaoZeke
Date: Sat, 02 May 2026 20:10:30 +0000
Message-ID: <515955.patch.07cde6253ef1@nixpkgs.nixlore.dev>
In-Reply-To: <515955@nixpkgs.nixlore.dev>
References: <515955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515955/commits/07cde6253ef1219caa0fc7e0af24ab82920f6ea2
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                      | 7 -------
 pkgs/by-name/co/conan/package.nix                    | 2 +-
 pkgs/by-name/d-/d-seams/package.nix                  | 2 +-
 pkgs/by-name/ra/rang/package.nix                     | 2 +-
 pkgs/development/python-modules/patch-ng/default.nix | 2 +-
 5 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6979189cf69a..6356c432ac35 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10437,13 +10437,6 @@
     githubId = 9850776;
     name = "Hans-Jörg Schurr";
   };
-  HaoZeke = {
-    email = "r95g10@gmail.com";
-    github = "HaoZeke";
-    githubId = 4336207;
-    name = "Rohit Goswami";
-    keys = [ { fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6"; } ];
-  };
   happy-river = {
     email = "happyriver93@runbox.com";
     github = "happy-river";
diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
index b3ca5f7f3134..43c647892b84 100644
--- a/pkgs/by-name/co/conan/package.nix
+++ b/pkgs/by-name/co/conan/package.nix
@@ -133,7 +133,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://conan.io";
     changelog = "https://github.com/conan-io/conan/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ HaoZeke ];
+    maintainers = [ ];
     mainProgram = "conan";
   };
 })
diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
index 4e3744ccdd04..fdb927462723 100644
--- a/pkgs/by-name/d-/d-seams/package.nix
+++ b/pkgs/by-name/d-/d-seams/package.nix
@@ -71,6 +71,6 @@ clangStdenv.mkDerivation rec {
     homepage = "https://dseams.info";
     license = lib.licenses.gpl3Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = [ lib.maintainers.HaoZeke ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ra/rang/package.nix b/pkgs/by-name/ra/rang/package.nix
index 03ef47a729c7..d9776e7e4a6d 100644
--- a/pkgs/by-name/ra/rang/package.nix
+++ b/pkgs/by-name/ra/rang/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Minimal, Header only Modern c++ library for terminal goodies";
     homepage = "https://agauniyal.github.io/rang/";
     license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.HaoZeke ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/patch-ng/default.nix b/pkgs/development/python-modules/patch-ng/default.nix
index 8c7a65c5e626..652e919bd157 100644
--- a/pkgs/development/python-modules/patch-ng/default.nix
+++ b/pkgs/development/python-modules/patch-ng/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     description = "Library to parse and apply unified diffs";
     homepage = "https://github.com/conan-io/python-patch";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ HaoZeke ];
+    maintainers = [ ];
   };
 }
