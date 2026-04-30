From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/53] home-assistant-custom-components.fellow: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:41 +0000
Message-ID: <514908.patch.950e7a867b22@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/950e7a867b225ea4ef95ba8c0055f5b73f9f5778
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/fellow/package.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/fellow/package.nix b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
index dca7caeaa3d2..79b4879f6058 100644
--- a/pkgs/servers/home-assistant/custom-components/fellow/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/fellow/package.nix
@@ -8,12 +8,12 @@
 }:
 
 buildHomeAssistantComponent rec {
-  owner = "NewsGuyTor";
+  owner = "kristofferR";
   domain = "fellow";
   version = "1.3.3";
 
   src = fetchFromGitHub {
-    owner = "NewsGuyTor";
+    owner = "kristofferR";
     repo = "FellowAiden-HomeAssistant";
     tag = "v${version}";
     hash = "sha256-n1D/kP1vxc+/kgZGwl+5nLD6IzERmMXeiQjSKZGiqvc=";
@@ -27,9 +27,9 @@ buildHomeAssistantComponent rec {
   ];
 
   meta = {
-    changelog = "https://github.com/NewsGuyTor/FellowAiden-HomeAssistant/releases/tag/${src.tag}";
+    changelog = "https://github.com/kristofferR/FellowAiden-HomeAssistant/releases/tag/${src.tag}";
     description = "Home Assistant integration for Fellow Aiden coffee brewer";
-    homepage = "https://github.com/NewsGuyTor/FellowAiden-HomeAssistant";
+    homepage = "https://github.com/kristofferR/FellowAiden-HomeAssistant";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
