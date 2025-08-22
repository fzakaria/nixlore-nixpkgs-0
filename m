From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gaugePlugins.makeGaugePlugin: fix update script
Date: Fri, 22 Aug 2025 10:31:19 +0000
Message-ID: <435848.patch.9b8e21797716@nixpkgs.nixlore.dev>
In-Reply-To: <435848@nixpkgs.nixlore.dev>
References: <435848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435848/commits/9b8e21797716a4b883ff39318c8f806814459c10
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
index 36025ca24492..5ef494782c42 100644
--- a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
+++ b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
@@ -69,7 +69,7 @@ stdenvNoCC.mkDerivation (
 
         set -e
 
-        dirname="pkgs/development/tools/gauge/plugins/${pname}"
+        dirname="pkgs/by-name/ga/gauge/plugins/${pname}"
 
         currentVersion=$(nix eval --raw -f default.nix gaugePlugins.${pname}.version)
 
