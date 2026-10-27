From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.blitzortung: 1.7.3 -> 1.7.4
Date: Tue, 27 Oct 2026 16:45:53 +0000
Message-ID: <579714.patch.c43e30837efd@nixpkgs.nixlore.dev>
In-Reply-To: <579714@nixpkgs.nixlore.dev>
References: <579714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579714/commits/c43e30837efdcde642e83906a07455fff3b4359c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/blitzortung/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
index 9275eec79a3f..514ba8284716 100644
--- a/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blitzortung/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mrk-its";
   domain = "blitzortung";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "mrk-its";
     repo = "homeassistant-blitzortung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h0a/VGdBgmtm4iUgfg0ScIVwboP25N+43H+RlmD6/0M=";
+    hash = "sha256-f1qmDaWwnAeEAr/NdZoU8g9GCkzCGakk2vzWdZHnEag=";
   };
 
   dependencies = [
