From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/73] home-assistant-custom-components.yoto_ha: 3.1.1 -> 3.2.0
Date: Wed, 06 May 2026 16:42:44 +0000
Message-ID: <517365.patch.c7ab9f2cb1b5@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/c7ab9f2cb1b5232f294c520270ff9c86a197eae0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cdnninja/yoto_ha/compare/v3.1.1...v3.2.0

Changelog: https://github.com/cdnninja/yoto_ha/releases/tag/v3.2.0
---
 .../home-assistant/custom-components/yoto_ha/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
index 40b65071c3a8..e1b2181412b9 100644
--- a/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yoto_ha/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "cdnninja";
   domain = "yoto";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "cdnninja";
     repo = "yoto_ha";
     tag = "v${version}";
-    hash = "sha256-187rLCHKYS8w7i+q99K1vP3ry8Z7Tbg8F3c95QPKTq8=";
+    hash = "sha256-t//Ox8Ytwjp7kTdz8k1QZyDyejW+mZBt1auncikBYb0=";
   };
 
   dependencies = [
