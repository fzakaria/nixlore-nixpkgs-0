From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.6.0 -> 2.7.0
Date: Mon, 30 Nov 2026 18:47:42 +0000
Message-ID: <595711.patch.dc74a62c081a@nixpkgs.nixlore.dev>
In-Reply-To: <595711@nixpkgs.nixlore.dev>
References: <595711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595711/commits/dc74a62c081aff401bee534d1112854dcf030538
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 2043352bd1f0..216f4af338cc 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4tFzzNoh6iFfAqp+MEqYa7wMFvDGK6eiLQGjU/NSuXM=";
+    hash = "sha256-IsPMtkwOqNRUPH75khnF1y1rduIrGV+wAg1ePt2rDzM=";
   };
 
   ignoreVersionRequirement = [
