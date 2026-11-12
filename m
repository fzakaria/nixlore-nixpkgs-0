From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.localthings: 0.35.0 -> 0.38.0
Date: Thu, 12 Nov 2026 09:33:33 +0000
Message-ID: <587086.patch.c393da787c7c@nixpkgs.nixlore.dev>
In-Reply-To: <587086@nixpkgs.nixlore.dev>
References: <587086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587086/commits/c393da787c7ce544c1683c4c8139bbb0325d4749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/localthings/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
index f64b02de3386..1f8882c3e8ce 100644
--- a/pkgs/servers/home-assistant/custom-components/localthings/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mbillow";
   domain = "localthings";
-  version = "0.35.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "mbillow";
     repo = "localthings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1ea43JpOvi1IOL2BX4snvryMBWKTiv6zML2FSY20ZSE=";
+    hash = "sha256-W06JwF9wU3aocDOTlDM+27RPArRklCwDfMg6xl3yPcM=";
   };
 
   dependencies = [
