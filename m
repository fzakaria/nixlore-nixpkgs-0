From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] gaugePlugins.html-report: fix updateScript
Date: Tue, 10 Nov 2026 05:35:06 +0000
Message-ID: <585926.patch.3b457c56d780@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/3b457c56d780a7db18b8cade69ca99d8b9422073
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
index e720d8694304..8fc343fae87d 100644
--- a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
+++ b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
@@ -68,7 +68,7 @@ stdenvNoCC.mkDerivation (
 
         set -e
 
-        dirname="pkgs/development/tools/gauge/plugins/${pname}"
+        dirname="pkgs/by-name/ga/gauge/plugins/${pname}"
 
         currentVersion=$(nix eval --raw -f default.nix gaugePlugins.${pname}.version)
 
