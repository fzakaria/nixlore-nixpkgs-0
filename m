From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.bodymiscale: 2026.10.3 -> 2026.10.5
Date: Tue, 03 Nov 2026 20:05:51 +0000
Message-ID: <582807.patch.15507d9b2723@nixpkgs.nixlore.dev>
In-Reply-To: <582807@nixpkgs.nixlore.dev>
References: <582807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582807/commits/15507d9b2723d1f250e75bb73cd6b84d2fdfc21e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/bodymiscale/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
index 7b0ce2678f8f..7f7594249533 100644
--- a/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/bodymiscale/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "dckiller51";
   domain = "bodymiscale";
-  version = "2026.10.3";
+  version = "2026.10.5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = domain;
     rev = version;
-    hash = "sha256-jy/KUSJi4jlnOXeBJVGzu6fMTugDJctC2R4uEHjLY0g=";
+    hash = "sha256-4JfglF1kVGBouKIhPodDU+V2cxZv5NX3mti9EvSOtIU=";
   };
 
   dependencies = [
