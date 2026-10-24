From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ingress: 1.3.2 -> 1.4.0
Date: Sat, 24 Oct 2026 14:40:49 +0000
Message-ID: <578339.patch.5a6713605b37@nixpkgs.nixlore.dev>
In-Reply-To: <578339@nixpkgs.nixlore.dev>
References: <578339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578339/commits/5a6713605b37e3c14bdde7eb7899287b8cceb1c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/ingress/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ingress/package.nix b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
index fd8fc1656018..0d24c6bcfa9a 100644
--- a/pkgs/servers/home-assistant/custom-components/ingress/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "lovelylain";
   domain = "ingress";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass_ingress";
     tag = version;
-    hash = "sha256-YLrt1EGU8749cuqZP/Eu+A30M35fpFQcjgosAd36a8c=";
+    hash = "sha256-1JmCtf+41gXuBhOB1aNzpTRxdXat/fjKQYk4Bt7Kre0=";
   };
 
   meta = {
