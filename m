From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nushellPlugins.highlight, nushellPlugins.units: mark broken
Date: Wed, 03 Sep 2025 14:23:53 +0000
Message-ID: <439871.patch.c9d191f40ba4@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871/commits/c9d191f40ba4c9de9889aeccba153d8c7e8b07af
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plugins require upstream compatibility with nushell `0.107.0`
---
 pkgs/shells/nushell/plugins/hcl.nix       | 1 +
 pkgs/shells/nushell/plugins/highlight.nix | 1 +
 pkgs/shells/nushell/plugins/units.nix     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
index f90f205cb2cb..957119ff6c62 100644
--- a/pkgs/shells/nushell/plugins/hcl.nix
+++ b/pkgs/shells/nushell/plugins/hcl.nix
@@ -33,5 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/Yethal/nu_plugin_hcl";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yethal ];
+    broken = true;
   };
 })
diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
index adabab53b4c0..9c166c97a772 100644
--- a/pkgs/shells/nushell/plugins/highlight.nix
+++ b/pkgs/shells/nushell/plugins/highlight.nix
@@ -34,5 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/cptpiepmatz/nu-plugin-highlight";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mgttlinger ];
+    broken = true;
   };
 })
diff --git a/pkgs/shells/nushell/plugins/units.nix b/pkgs/shells/nushell/plugins/units.nix
index 542c26f223fd..021ebe374490 100644
--- a/pkgs/shells/nushell/plugins/units.nix
+++ b/pkgs/shells/nushell/plugins/units.nix
@@ -30,5 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/JosephTLyons/nu_plugin_units";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mgttlinger ];
+    broken = true;
   };
 })
