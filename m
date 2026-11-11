From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.omnik_inverter: 4.0.1 -> 4.0.2 upstream changelog: https://github.com/robbinjanssen/home-assistant-omnik-inverter/releases
Date: Wed, 11 Nov 2026 07:42:21 +0000
Message-ID: <586594.patch.defa6433807b@nixpkgs.nixlore.dev>
In-Reply-To: <586594@nixpkgs.nixlore.dev>
References: <586594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586594/commits/defa6433807b65d704901957e18d8ac4ee80493d
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/omnik_inverter/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
index 1b3c927f7da5..88d3a9c6c110 100644
--- a/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/omnik_inverter/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "robbinjanssen";
   domain = "omnik_inverter";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "robbinjanssen";
     repo = "home-assistant-omnik-inverter";
     tag = version;
-    hash = "sha256-jbUEkWgnq+GODPgzK1y1bXLDuRrfEg6wZn6WpDH2SZ0=";
+    hash = "sha256-xPnN7vH6IN6TwFRS4GmdyQU4UNSf1iMzGu/NdBdfWHc=";
   };
 
   dependencies = [
