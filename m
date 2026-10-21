From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.auto-entities: 2.8.2 -> 2.8.3
Date: Wed, 21 Oct 2026 01:10:15 +0000
Message-ID: <576622.patch.6274e0b7e442@nixpkgs.nixlore.dev>
In-Reply-To: <576622@nixpkgs.nixlore.dev>
References: <576622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576622/commits/6274e0b7e4425d2f36ef5f00fd5b7d3e9a6eacb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/auto-entities/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
index 4bb1f3d8f2c9..9fd3d5684e4b 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "auto-entities";
-  version = "2.8.2";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "Lint-Free-Technology";
     repo = "lovelace-auto-entities";
     tag = "v${version}";
-    hash = "sha256-uonykttWzmqV6TV5tyPvfICRjeEA5rqREhWbptR0WCU=";
+    hash = "sha256-I6OzeV36TgpRWVBHfB4VIoPaUT4iI0vD+7CrDKVWs3k=";
   };
 
-  npmDepsHash = "sha256-i3rr4Ep2UiYWBZmXG+kNmlljZ+bup6QU2zYEPeQvO4A=";
+  npmDepsHash = "sha256-Or9iohcOeAGQzwk8+qVxZOMQ1sLsptSRtlFqNn4u8NQ=";
 
   installPhase = ''
     runHook preInstall
