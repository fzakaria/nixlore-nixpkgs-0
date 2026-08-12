From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ingress: 1.3.0 -> 1.3.2
Date: Wed, 12 Aug 2026 14:35:16 +0000
Message-ID: <551904.patch.f7c5354bb9f0@nixpkgs.nixlore.dev>
In-Reply-To: <551904@nixpkgs.nixlore.dev>
References: <551904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551904/commits/f7c5354bb9f0574dd12a84cce8303b0696a8efbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/ingress/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ingress/package.nix b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
index b98db4f02014..fd8fc1656018 100644
--- a/pkgs/servers/home-assistant/custom-components/ingress/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "lovelylain";
   domain = "ingress";
-  version = "1.3.0";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass_ingress";
     tag = version;
-    hash = "sha256-TvKmWDYiO4HlRWdsoya2fJalbIQnMzDodQWB9o6yGAo=";
+    hash = "sha256-YLrt1EGU8749cuqZP/Eu+A30M35fpFQcjgosAd36a8c=";
   };
 
   meta = {
