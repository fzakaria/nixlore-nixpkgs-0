From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: fix a typo
Date: Mon, 29 Sep 2025 21:39:03 +0000
Message-ID: <447309.patch.aff78f7433c8@nixpkgs.nixlore.dev>
In-Reply-To: <447309@nixpkgs.nixlore.dev>
References: <447309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447309/commits/aff78f7433c8232c66eab5f8cf4f9e90b801fdbe
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index e969e1be3a36..a9e58d9c4e3f 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -116,7 +116,7 @@ let
 
         To set the configuration file directly, use the [`gitConfigFile`](#opt-gitConfigFile) option instead.
 
-        To set the configuration file for individual calls, use `fetchurl { gitConfigFile = "..."; }`.
+        To set the configuration file for individual calls, use `fetchgit { gitConfigFile = "..."; }`.
       '';
       default = { };
       example = {
