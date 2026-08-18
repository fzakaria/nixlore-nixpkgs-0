From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.desktop_notifications: 0.114.1 -> 0.115.0
Date: Tue, 18 Aug 2026 10:29:27 +0000
Message-ID: <553868.patch.551d0ec6b200@nixpkgs.nixlore.dev>
In-Reply-To: <553868@nixpkgs.nixlore.dev>
References: <553868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553868/commits/551d0ec6b2008b7af301ec2486b78b90a1030b0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell/plugins/desktop_notifications/package.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
index 76cc59030954..fb355f91d78b 100644
--- a/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/desktop_notifications/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_desktop_notifications";
-  version = "0.114.1";
+  version = "0.115.0";
 
   src = fetchFromGitHub {
     owner = "FMotalleb";
     repo = "nu_plugin_desktop_notifications";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/41DHPv9UKHUY551UppiauEiwoB0qQnkSrl6pHytwLs=";
+    hash = "sha256-6J6CNc5NDBk5PgIbjUHjgzUXZuLX3Ws/FKtXjyxoqHo=";
   };
 
-  cargoHash = "sha256-csBlo1Gly1LbvMxfmydmLlzhQh7ul2haLr7IAq/GlbI=";
+  cargoHash = "sha256-yQqUm3pQn4U+9U37c/XajZIvosbbraMJTujhdFi6xRI=";
 
   passthru.updateScript = nix-update-script { };
 
