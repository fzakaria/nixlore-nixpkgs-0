From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.home_connect_alt: 1.5.0 -> 1.5.0-b1
Date: Tue, 17 Nov 2026 11:40:30 +0000
Message-ID: <589478.patch.4c383b07a52b@nixpkgs.nixlore.dev>
In-Reply-To: <589478@nixpkgs.nixlore.dev>
References: <589478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589478/commits/4c383b07a52baff3ebe31e5ece0186f8856cc533
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/home_connect_alt/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix b/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
index d597a0343128..0d10e32d0fec 100644
--- a/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/home_connect_alt/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "ekutner";
   domain = "home_connect_alt";
-  version = "1.5.0";
+  version = "1.5.0-b1";
 
   src = fetchFromGitHub {
     owner = "ekutner";
     repo = "home-connect-hass";
     tag = version;
-    hash = "sha256-7bLTFylvbQmdNvfiFncWjPSnjk/x7q7ipITUKzMzkIA=";
+    hash = "sha256-i4yg+f9dCIshw1xsSZuVOE5uHcTJ5etQpct6vfPmK3M=";
   };
 
   dependencies = [ home-connect-async ];
