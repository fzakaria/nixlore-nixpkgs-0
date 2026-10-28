From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.10.4 -> 0.10.5-b.0
Date: Wed, 28 Oct 2026 18:02:57 +0000
Message-ID: <580168.patch.0e428692dfee@nixpkgs.nixlore.dev>
In-Reply-To: <580168@nixpkgs.nixlore.dev>
References: <580168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580168/commits/0e428692dfee677679b4e3d42039b9ff93a23f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mass-queue/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 566ad168663d..f6ff5e369d27 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.10.4";
+  version = "0.10.5-b.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
     tag = "v${version}";
-    hash = "sha256-VLX32fDcqnwYqbcHUPNtfjPgw0grxNSbUjkMce4pKDA=";
+    hash = "sha256-DzvjtXr4SzmOBkCucEdgLK3NAueLm2BOnqG0FwFa8I0=";
   };
 
   dependencies = [
