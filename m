From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_047/100]_gnome-system-monitor:_49.1_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:31 +0000
Message-ID: <501286.patch.eca2425476ef@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/eca2425476eff55eb8ebf1eb957af465db97e7bf
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-system-monitor/-/compare/49.1...50.0
---
 pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch | 6 +++---
 pkgs/by-name/gn/gnome-system-monitor/package.nix     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch b/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
index 967ef5e15542..9f1fb926cced 100644
--- a/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
+++ b/pkgs/by-name/gn/gnome-system-monitor/fix-paths.patch
@@ -1,7 +1,7 @@
-diff --git a/src/gsm_pkexec.cpp b/src/gsm_pkexec.cpp
+diff --git a/src/actions/gsm_pkexec.cpp b/src/actions/gsm_pkexec.cpp
 index 5e1edf2f..717d7bf1 100644
---- a/src/gsm_pkexec.cpp
-+++ b/src/gsm_pkexec.cpp
+--- a/src/actions/gsm_pkexec.cpp
++++ b/src/actions/gsm_pkexec.cpp
 @@ -36,5 +36,6 @@ gsm_pkexec_create_root_password_dialog (const char *command)
  gboolean
  procman_has_pkexec (void)
diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
index e088992f463b..ee47dd258239 100644
--- a/pkgs/by-name/gn/gnome-system-monitor/package.nix
+++ b/pkgs/by-name/gn/gnome-system-monitor/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-system-monitor";
-  version = "49.1";
+  version = "50.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-system-monitor/${lib.versions.major finalAttrs.version}/gnome-system-monitor-${finalAttrs.version}.tar.xz";
-    hash = "sha256-kVtqMhraEuunv1eMIMn+XkH1XVMoR8vRJLvdquwR1w8=";
+    hash = "sha256-pBOKp1S0WExG3pH60daF4nsSvCRX3nYYY7a+AthMSGI=";
   };
 
   patches = [
