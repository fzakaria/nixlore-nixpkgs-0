From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.4.0 -> 2.4.1
Date: Tue, 03 Nov 2026 08:05:40 +0000
Message-ID: <582580.patch.ece056835b81@nixpkgs.nixlore.dev>
In-Reply-To: <582580@nixpkgs.nixlore.dev>
References: <582580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582580/commits/ece056835b81e8ced86b4c9a8a3de3b8fa917073
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 85c5f14178e9..83258c0f206a 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AXxNtAqGq/NFZkJhFZ55ZuFul+gNeIxdWrW8lMQxqv4=";
+    hash = "sha256-50sla8WkM/oQ0+Y/1tBdI4+JHT2V09uFqkSj9IFV0+Q=";
   };
 
   ignoreVersionRequirement = [
