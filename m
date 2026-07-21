From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] home-assistant-custom-components.powercalc: 1.22.0 -> 1.23.0
Date: Tue, 21 Jul 2026 19:09:53 +0000
Message-ID: <544312.patch.a6ddfa5b36cf@nixpkgs.nixlore.dev>
In-Reply-To: <544312@nixpkgs.nixlore.dev>
References: <544312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544312/commits/a6ddfa5b36cfe1e495ffed6f494b0fe6b4930d1a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bramstroker/homeassistant-powercalc/compare/v1.22.0...v1.23.0

Changelog: https://github.com/bramstroker/homeassistant-powercalc/releases/tag/v1.23.0
---
 .../home-assistant/custom-components/powercalc/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
index 6f7e85e3e3ba..7c632fe29365 100644
--- a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "bramstroker";
   domain = "powercalc";
-  version = "1.22.0";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-powercalc";
     tag = "v${version}";
-    hash = "sha256-JToHHnteIH6uJEZSl22hBsUxkf7Cj0s1sPaAcKmaFao=";
+    hash = "sha256-WmbmKYcGwuny6Z2WLNZOACNs1jjKKlL9Dwvvd0Q2ass=";
   };
 
   dependencies = [ numpy ];
