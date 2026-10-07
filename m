From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] home-assistant-custom-components.lovelace_gen: 0.1.3 -> 6
Date: Wed, 07 Oct 2026 16:30:40 +0000
Message-ID: <571402.patch.5220c363c885@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/5220c363c8857930964f7d29a84f2fdff3b5fad4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thomasloven/hass-lovelace_gen/releases/tag/6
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
