From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.lovelace_gen: 0.1.3 -> 6
Date: Fri, 08 May 2026 12:57:31 +0000
Message-ID: <518050.patch.405075203c9e@nixpkgs.nixlore.dev>
In-Reply-To: <518050@nixpkgs.nixlore.dev>
References: <518050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518050/commits/405075203c9e1469f1a2b4053f45df93735ef028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/lovelace_gen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix b/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix
index 792f8d33f8a6..4a41e989eba6 100644
--- a/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "thomasloven";
   domain = "lovelace_gen";
-  version = "0.1.3";
+  version = "6";
 
   src = fetchFromGitHub {
     owner = "thomasloven";
     repo = "hass-lovelace_gen";
     tag = version;
-    hash = "sha256-YGqvdoOs9/Etfldoee3mgDQjtveLa/LovwX/IduYyjg=";
+    hash = "sha256-GYchomeY9NuQXqBWC0y1G/a+aYTIseatF6UHi/6wN9Q=";
   };
 
   dependencies = [ jinja2 ];
