From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/37] home-assistant-custom-components.omnik_inverter: 3.0.0 -> 4.0.1
Date: Fri, 16 Oct 2026 21:02:07 +0000
Message-ID: <574983.patch.5799a2fba4d8@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/5799a2fba4d898f69734aaf2042f23a7e5476381
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robbinjanssen/home-assistant-omnik-inverter/compare/3.0.0...4.0.1

Changelog: https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/4.0.1
---
 .../custom-components/omnik_inverter/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
index 45152a97901e..1b3c927f7da5 100644
--- a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "robbinjanssen";
   domain = "omnik_inverter";
-  version = "3.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "robbinjanssen";
     repo = "home-assistant-omnik-inverter";
     tag = version;
-    hash = "sha256-L9us48J8fpIK3QHeEe3VhIAYBXbYegWYDi7OjeUollU=";
+    hash = "sha256-jbUEkWgnq+GODPgzK1y1bXLDuRrfEg6wZn6WpDH2SZ0=";
   };
 
   dependencies = [
