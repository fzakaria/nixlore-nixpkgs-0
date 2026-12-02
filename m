From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.11.0 -> v0.10.4
Date: Wed, 02 Dec 2026 01:42:35 +0000
Message-ID: <596371.patch.7af533f3ff5c@nixpkgs.nixlore.dev>
In-Reply-To: <596371@nixpkgs.nixlore.dev>
References: <596371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596371/commits/7af533f3ff5c8dad28d13d3be0e847448113acd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mass-queue/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 6478c410f358..c116b4aed4fd 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.11.0";
+  version = "v0.10.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
     tag = version;
-    hash = "sha256-PpE5hZTGTkgqB8SYjTN0vIKtPUoqbYX5UskwnXbJz44=";
+    hash = "sha256-VLX32fDcqnwYqbcHUPNtfjPgw0grxNSbUjkMce4pKDA=";
   };
 
   dependencies = [
