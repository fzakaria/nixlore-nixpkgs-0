From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.yandex-station: 3.21.4 -> 3.22.1
Date: Wed, 07 Oct 2026 05:43:47 +0000
Message-ID: <571184.patch.3eb18d4f0ae5@nixpkgs.nixlore.dev>
In-Reply-To: <571184@nixpkgs.nixlore.dev>
References: <571184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571184/commits/3eb18d4f0ae520a29021832c3a1d7874010cbb4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/yandex-station/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index ae6cbed77410..2513b0864f0c 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "AlexxIT";
   domain = "yandex_station";
-  version = "3.21.4";
+  version = "3.22.1";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "YandexStation";
     tag = "v${version}";
-    hash = "sha256-NbR8CqF7dr0q2nFZHi90IGmDELflcboeJTlVeYoBdvw=";
+    hash = "sha256-EzW+nyFTTjCsx8RBg9c193GAIRJivwrw96keSdVRIX0=";
   };
 
   dependencies = [
