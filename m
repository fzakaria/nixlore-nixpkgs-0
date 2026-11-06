From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tibber_local: 2026.10.7 -> 2026.11.0
Date: Fri, 06 Nov 2026 08:58:40 +0000
Message-ID: <583931.patch.89aa55863b48@nixpkgs.nixlore.dev>
In-Reply-To: <583931@nixpkgs.nixlore.dev>
References: <583931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583931/commits/89aa55863b4847bd5d1b979b9c9c67c8a57e1899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index dfe791d649c4..44e936a56edb 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.10.7";
+  version = "2026.11.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-567BnqukC/1co2RdpT3kzu6c7uV9QhfbFnDZ0PzzxBA=";
+    hash = "sha256-t97r/SMHhJWULN230OyLzCf83cGXM+WWa0i7GV1rSsI=";
   };
 
   dependencies = [
