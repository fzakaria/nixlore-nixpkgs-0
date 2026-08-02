From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pkgs/servers: fix typos
Date: Sun, 02 Aug 2026 16:32:05 +0000
Message-ID: <548474.patch.2176cc9b3fd8@nixpkgs.nixlore.dev>
In-Reply-To: <548474@nixpkgs.nixlore.dev>
References: <548474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548474/commits/2176cc9b3fd84b80a231bc02db17eaa018a6a5c3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/servers/home-assistant/custom-components/README.md         | 2 +-
 pkgs/servers/home-assistant/update-component-packages.py        | 2 +-
 pkgs/servers/icingaweb2/theme-lsd/default.nix                   | 2 +-
 .../monitoring/nagios-plugins/check_wmi_plus/default.nix        | 2 +-
 pkgs/servers/sql/postgresql/ext/smlar.nix                       | 2 +-
 pkgs/servers/web-apps/wordpress/packages/default.nix            | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
index b8b1fed85764..deba06c5ca22 100644
--- a/pkgs/servers/home-assistant/custom-components/README.md
+++ b/pkgs/servers/home-assistant/custom-components/README.md
@@ -12,7 +12,7 @@ function arguments. Pass them into `dependencies` for them to
 be available to Home Assistant.
 
 Out-of-tree components need to use Python packages from
-`home-assistant.python3Pacakges` as to not introduce conflicting package
+`home-assistant.python3Packages` as to not introduce conflicting package
 versions into the Python environment.
 
 
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index fa4eadd027ba..784f4e16d55d 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -148,7 +148,7 @@ def repository_root() -> str:
     return os.path.abspath(sys.argv[0] + "/../../../..")
 
 
-# For a package attribute and and an extra, check if the package exposes it via passthru.optional-dependencies
+# For a package attribute and an extra, check if the package exposes it via passthru.optional-dependencies
 def has_extra(package: str, extra: str):
     cmd = [
         "nix-instantiate",
diff --git a/pkgs/servers/icingaweb2/theme-lsd/default.nix b/pkgs/servers/icingaweb2/theme-lsd/default.nix
index 0b6c110e9f13..5e34bd043e4d 100644
--- a/pkgs/servers/icingaweb2/theme-lsd/default.nix
+++ b/pkgs/servers/icingaweb2/theme-lsd/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Psychadelic theme for IcingaWeb 2";
+    description = "Psychedelic theme for IcingaWeb 2";
     homepage = "https://github.com/Mikesch-mp/icingaweb2-theme-lsd";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
diff --git a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
index b7bc0cb46fa1..bdbfbe464496 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   pname = "check-wmi-plus";
   version = "1.65";
 
-  # Upstream has been moved from Github to tarballs on the author's website.
+  # Upstream has been moved from GitHub to tarballs on the author's website.
   # See https://edcint.co.nz/checkwmiplus/releases/
   src = fetchFromGitHub {
     owner = "speartail";
diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
index e02e7aa2334b..a76353fa10df 100644
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ b/pkgs/servers/sql/postgresql/ext/smlar.nix
@@ -18,7 +18,7 @@ postgresqlBuildExtension {
   makeFlags = [ "USE_PGXS=1" ];
 
   meta = {
-    description = "Compute similary of any one-dimensional arrays";
+    description = "Compute similarity of any one-dimensional arrays";
     homepage = "http://sigaev.ru/git/gitweb.cgi?p=smlar.git";
     platforms = postgresql.meta.platforms;
     license = lib.licenses.bsd2;
diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index c7630cbeb1a5..43780dd9362f 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -116,7 +116,7 @@ let
         }
       ) { };
 
-      # Filter out all characters that might occur in a version string but that that are not allowed
+      # Filter out all characters that might occur in a version string but that are not allowed
       # in store paths.
       filterWPString =
         builtins.replaceStrings
