From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.5.0 -> 2.6.0
Date: Thu, 19 Nov 2026 22:53:40 +0000
Message-ID: <590648.patch.8d5d3cd4ab85@nixpkgs.nixlore.dev>
In-Reply-To: <590648@nixpkgs.nixlore.dev>
References: <590648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590648/commits/8d5d3cd4ab854c33e955889c5dba9254dc3f06db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 47e9b5614bc5..2043352bd1f0 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5FJngWHghZW8xvL6ZkkEJDqHVLHGgHUG/gappayuEsE=";
+    hash = "sha256-4tFzzNoh6iFfAqp+MEqYa7wMFvDGK6eiLQGjU/NSuXM=";
   };
 
   ignoreVersionRequirement = [
