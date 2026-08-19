From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atuin: fix documentation link
Date: Wed, 19 Aug 2026 03:51:09 +0000
Message-ID: <554171.patch.710173bf9d68@nixpkgs.nixlore.dev>
In-Reply-To: <554171@nixpkgs.nixlore.dev>
References: <554171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554171/commits/710173bf9d6860ba855f80e8b324c6fd0e55ef17
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The atuin docs now require the version in the URL else it will redirect
to its 404 page. Since atuin pkg version cannot be taken (e.g.
pkgs.atuin.version), the link used is the latest version of the docs
---
 nixos/modules/programs/atuin.nix      | 4 ++--
 nixos/modules/services/misc/atuin.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
index 51541959606a..c473c56e21f1 100644
--- a/nixos/modules/programs/atuin.nix
+++ b/nixos/modules/programs/atuin.nix
@@ -60,7 +60,7 @@ in
       description = ''
         Configuration written to {file}`/etc/atuin/config.toml`.
 
-        See <https://docs.atuin.sh/configuration/config/> for the full list
+        See <https://docs.atuin.sh/latest/configuration/config/> for the full list
         of options.
       '';
     };
@@ -99,7 +99,7 @@ in
         {file}`/etc/atuin/themes/theme-name.toml`
         where the name of each attribute is the theme-name
 
-        See <https://docs.atuin.sh/guide/theming/> for the full list
+        See <https://docs.atuin.sh/latest/guide/theming/> for the full list
         of options.
       '';
       default = { };
diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
index 4a851089cca5..3821275a56a0 100644
--- a/nixos/modules/services/misc/atuin.nix
+++ b/nixos/modules/services/misc/atuin.nix
@@ -74,7 +74,7 @@ in
         default = null;
         description = ''
           Environment file, used to set any secret ATUIN_* environment variables, such as ATUIN_DB_URI containing a password.
-          See https://docs.atuin.sh/cli/self-hosting/server-setup/#configuration for available environment variables.
+          See <https://docs.atuin.sh/latest/self-hosting/server-setup/#configuration> for available environment variables.
         '';
       };
     };
