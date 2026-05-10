From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.10.1 -> 0.10.1-dev
Date: Sun, 10 May 2026 12:35:46 +0000
Message-ID: <518686.patch.db8000ff2834@nixpkgs.nixlore.dev>
In-Reply-To: <518686@nixpkgs.nixlore.dev>
References: <518686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518686/commits/db8000ff2834154a94c798ee81ea211ca4a4cfc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mass-queue/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 333f562ecead..2fca0f1d3547 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.10.1";
+  version = "0.10.1-dev";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
     tag = "v${version}";
-    hash = "sha256-Q41/DAwXByeq0Qim3U735XYpLsI2DQqe5r1mJ3N/I2w=";
+    hash = "sha256-T7F06fURCxJHH8N1noSzfB/u0ZPFQTwLkfqBOxnOckU=";
   };
 
   dependencies = [
