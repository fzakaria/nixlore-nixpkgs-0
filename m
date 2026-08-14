From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] home-assistant-custom-components.valetudo: 2026.01.1 -> 2026.08.0
Date: Fri, 14 Aug 2026 19:53:34 +0000
Message-ID: <552745.patch.d99b247c1803@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/d99b247c180372aeb90ae3d9db6f5be9fe86245c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Hypfer/hass-valetudo/compare/2026.01.1...2026.08.0
---
 .../home-assistant/custom-components/valetudo/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/valetudo/package.nix b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
index d1b7e0717600..88872566a984 100644
--- a/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
@@ -6,13 +6,13 @@
 buildHomeAssistantComponent rec {
   owner = "Hypfer";
   domain = "valetudo";
-  version = "2026.01.1";
+  version = "2026.08.0";
 
   src = fetchFromGitHub {
     owner = "Hypfer";
     repo = "hass-valetudo";
     tag = "${version}";
-    hash = "sha256-xJ8kA+ujWuen5660GWZSo90WsHpfwQVStIheaIRxAg8=";
+    hash = "sha256-gUPlE+JeX9+Vm2MFg/FzMzLWrAhi8FcoG+YpZSlhNLs=";
   };
   meta = {
     description = "Valetudo for Home Assistant";
