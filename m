From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/64] home-assistant-custom-components.home_connect_alt: 1.3.0-b1 -> 1.3.2
Date: Fri, 31 Oct 2025 22:51:02 +0000
Message-ID: <457380.patch.f46f86ec8e22@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/f46f86ec8e226ebae27ec7e241bc527a9f6cdbc5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ekutner/home-connect-hass/releases/tag/1.3.1
https://github.com/ekutner/home-connect-hass/releases/tag/1.3.2
---
 .../custom-components/home_connect_alt/package.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix b/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
index 437966685e95..ad47b44e5655 100644
--- a/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
@@ -8,18 +8,19 @@
 buildHomeAssistantComponent rec {
   owner = "ekutner";
   domain = "home_connect_alt";
-  version = "1.3.0-b1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "ekutner";
     repo = "home-connect-hass";
     tag = version;
-    hash = "sha256-jWrVHwMdzjG0gHWl1NS6WAzdmlmS20BUmh6HzplsGgw=";
+    hash = "sha256-t5Af58HgYVMZki/93t63X2JPXDJm7PPt84yGj7MJKkE=";
   };
 
   dependencies = [ home-connect-async ];
 
   meta = with lib; {
+    changelog = "https://github.com/ekutner/home-connect-hass/releases/tag/${src.tag}";
     description = "Alternative (and improved) Home Connect integration for Home Assistant";
     homepage = "https://github.com/ekutner/home-connect-hass";
     maintainers = with maintainers; [ kranzes ];
