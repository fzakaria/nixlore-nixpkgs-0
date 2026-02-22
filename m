From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.omnik_inverter: 2.6.4 -> 3.0.0
Date: Sun, 22 Feb 2026 00:06:12 +0000
Message-ID: <492895.patch.225cc28b26aa@nixpkgs.nixlore.dev>
In-Reply-To: <492895@nixpkgs.nixlore.dev>
References: <492895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492895/commits/225cc28b26aa0dc9c3595f0647c47639b2f7daee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robbinjanssen/home-assistant-omnik-inverter/compare/v2.6.4...3.0.0

Changelog: https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/3.0.0
---
 .../custom-components/omnik_inverter/package.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
index 91edb53b71ff..45152a97901e 100644
--- a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "robbinjanssen";
   domain = "omnik_inverter";
-  version = "2.6.4";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "robbinjanssen";
     repo = "home-assistant-omnik-inverter";
-    tag = "v${version}";
-    hash = "sha256-O1NxT7u27xLydPqEqH72laU0tlYVrMPo0TwWIVNJ+0Q=";
+    tag = version;
+    hash = "sha256-L9us48J8fpIK3QHeEe3VhIAYBXbYegWYDi7OjeUollU=";
   };
 
   dependencies = [
@@ -24,7 +24,7 @@ buildHomeAssistantComponent rec {
   doCheck = false; # no tests
 
   meta = {
-    changelog = "https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/v${version}";
+    changelog = "https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases/tag/${src.tag}";
     description = "Omnik Inverter integration will scrape data from an Omnik inverter connected to your local network";
     homepage = "https://github.com/robbinjanssen/home-assistant-omnik-inverter";
     maintainers = with lib.maintainers; [ _9R ];
