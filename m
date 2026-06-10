From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] home-assistant-custom-components.blueprints-updater: 2.7.2 -> 2.7.3
Date: Wed, 10 Jun 2026 00:16:32 +0000
Message-ID: <530148.patch.62e9d6010259@nixpkgs.nixlore.dev>
In-Reply-To: <530148@nixpkgs.nixlore.dev>
References: <530148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530148/commits/62e9d6010259632f299ce68a57931d8fd645d193
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luuquangvu/blueprints-updater/compare/2.7.2...2.7.3

Changelog: https://github.com/luuquangvu/blueprints-updater/releases/tag/2.7.3
---
 .../custom-components/blueprints-updater/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index e061bb578741..a292540c5a2b 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.7.2";
+  version = "2.7.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-qWWb4n20wFiunvjYUFWXnze3kqYF4n2GCNy5Q34+7ao=";
+    hash = "sha256-Sb4ZUuOw4S8kh8N3fSgE35lD38LyvLW2oouot2zIWYg=";
   };
 
   patches = [
