From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.meshcore: 3.0.3 -> 3.0.5
Date: Sun, 08 Nov 2026 10:11:42 +0000
Message-ID: <584886.patch.613ceba8e5d2@nixpkgs.nixlore.dev>
In-Reply-To: <584886@nixpkgs.nixlore.dev>
References: <584886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584886/commits/613ceba8e5d201528baa9937aa459953886fc6b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/meshcore/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
index 311d3ae8eba7..fef85bd25521 100644
--- a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "meshcore-dev";
   domain = "meshcore";
-  version = "3.0.3";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G1mrYz40Z4Lrk5OBhk2i3knYA+tjfDFXYQibn2E5Y+A=";
+    hash = "sha256-Ax3pXdpj46AzaS6uBRxxn8LK74QcLUstmEh99bPFM2Y=";
   };
 
   dependencies = [
