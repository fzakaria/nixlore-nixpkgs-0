From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] home-assistant-custom-components.yandex-station: 3.21.1 -> 3.21.2
Date: Fri, 12 Jun 2026 20:21:41 +0000
Message-ID: <531142.patch.3d62ab0dc462@nixpkgs.nixlore.dev>
In-Reply-To: <531142@nixpkgs.nixlore.dev>
References: <531142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531142/commits/3d62ab0dc46225581a7c72de6f207dc4538ec429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexxIT/YandexStation/compare/v3.21.1...v3.21.2

Changelog: https://github.com/AlexxIT/YandexStation/releases/tag/v3.21.2
---
 .../custom-components/yandex-station/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index e0184650f843..3d20ca0510ea 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "AlexxIT";
   domain = "yandex_station";
-  version = "3.21.1";
+  version = "3.21.2";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "YandexStation";
     tag = "v${version}";
-    hash = "sha256-5a+631Gu7xaPq8EF+34bybm40YVTXPA/ylq6k8LPBNU=";
+    hash = "sha256-TjrBb7MatydixSEEAcM7ezQ8hDGKxTapD2h40c/0AxQ=";
   };
 
   dependencies = [
