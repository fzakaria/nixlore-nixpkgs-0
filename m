From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] home-assistant-custom-components.yandex-station: 3.22.1 -> 3.22.3
Date: Fri, 16 Oct 2026 21:02:14 +0000
Message-ID: <574983.patch.ff1c56e5f30d@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/ff1c56e5f30d80bc0c6abf470e858cb43e42ba54
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexxIT/YandexStation/compare/v3.22.1...v3.22.3

Changelog: https://github.com/AlexxIT/YandexStation/releases/tag/v3.22.3
---
 .../custom-components/yandex-station/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 2513b0864f0c..3aec68d517c4 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "AlexxIT";
   domain = "yandex_station";
-  version = "3.22.1";
+  version = "3.22.3";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "YandexStation";
     tag = "v${version}";
-    hash = "sha256-EzW+nyFTTjCsx8RBg9c193GAIRJivwrw96keSdVRIX0=";
+    hash = "sha256-xQRgklLCE18GdMFBNDJjxoiqitBedCbAHhP/v7zD2DM=";
   };
 
   dependencies = [
