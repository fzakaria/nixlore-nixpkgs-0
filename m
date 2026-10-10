From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.oref_alert: 7.0.1 -> 7.0.2
Date: Sat, 10 Oct 2026 05:30:04 +0000
Message-ID: <572361.patch.c322dfcb5b63@nixpkgs.nixlore.dev>
In-Reply-To: <572361@nixpkgs.nixlore.dev>
References: <572361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572361/commits/c322dfcb5b63da0ff74f119a335e70e06185f032
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/oref_alert/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
index edd2d4a4a6a6..79f1ac8b273f 100644
--- a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent rec {
   owner = "amitfin";
   domain = "oref_alert";
-  version = "7.0.1";
+  version = "7.0.2";
 
   src = fetchFromGitHub {
     owner = "amitfin";
     repo = "oref_alert";
     tag = "v${version}";
-    hash = "sha256-ZYV/pylzjzjDAR9v9CaCMUCS+ttCf5t3yii06tmjLm0=";
+    hash = "sha256-k+E6nLsUkAp6bguJvgaG+rIAP4CtedDAwk3AImbWaEw=";
   };
 
   # Do not publish cards, currently broken, attempting to write to nix store.
