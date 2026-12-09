From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.closest_intent: 0.2.1 -> 0.3.0
Date: Wed, 09 Dec 2026 05:52:44 +0000
Message-ID: <599703.patch.ad3a69db9c36@nixpkgs.nixlore.dev>
In-Reply-To: <599703@nixpkgs.nixlore.dev>
References: <599703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599703/commits/ad3a69db9c36406dfbf40332eca1edd119e85745
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/closest_intent/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
index 4f851dfe9697..276beac879be 100644
--- a/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/closest_intent/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "charludo";
   domain = "closest_intent";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass-closest-intent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rfmQso2UJsyyCA5F+0B/7gszxy6+RUpTJtil0CxdtyY=";
+    hash = "sha256-Dgq/e+/a8dZNPV8OTOblNYwb3gqkrpUvZ2bC18/RzpI=";
   };
 
   dependencies = [
