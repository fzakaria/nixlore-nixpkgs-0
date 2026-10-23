From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] home-assistant-custom-components.ingress: 1.3.2 -> 1.4.0
Date: Fri, 23 Oct 2026 20:24:28 +0000
Message-ID: <578029.patch.75916e2e7020@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/75916e2e70201c2881f50a0da492cc73e7b11ce4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lovelylain/hass_ingress/compare/1.3.2...1.4.0

Changelog: https://github.com/lovelylain/hass_ingress/releases/tag/1.4.0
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
