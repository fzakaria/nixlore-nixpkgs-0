From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.desktop_notifications: 0.111.0 -> 0.112.1
Date: Wed, 15 Apr 2026 01:57:58 +0000
Message-ID: <510150.patch.2d1f5a529040@nixpkgs.nixlore.dev>
In-Reply-To: <510150@nixpkgs.nixlore.dev>
References: <510150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510150/commits/2d1f5a529040881fec2bbb36ea89f033277813c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-desktop_notifications/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
index 91abb2d937ff..2f93abd3bf6c 100644
--- a/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
+++ b/pkgs/by-name/nu/nushell-plugin-desktop_notifications/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_desktop_notifications";
-  version = "0.111.0";
+  version = "0.112.1";
 
   src = fetchFromGitHub {
     owner = "FMotalleb";
     repo = "nu_plugin_desktop_notifications";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hcjJa+Y0N7QgVpxc/OJYCpYaZ6FLQiabvk7RLUjhZAI=";
+    hash = "sha256-QjzE0NjRgMYu85mhzCnvThfGwSv5wZIestwWt0SBHG0=";
   };
 
-  cargoHash = "sha256-nDRu9gaJGfuCKMgBptZPS5ANaPwKJ7BGAe10QI8skRM=";
+  cargoHash = "sha256-HHwbl4JdBioeM+9juTvSzMJO7uHX3NzOcKN+3YH+WZw=";
 
   passthru.updateScript = nix-update-script { };
 
