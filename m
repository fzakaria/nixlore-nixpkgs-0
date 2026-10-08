From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.dwd: 2026.2.0 -> 2026.10.0
Date: Thu, 08 Oct 2026 22:13:50 +0000
Message-ID: <571897.patch.4ec904d84e41@nixpkgs.nixlore.dev>
In-Reply-To: <571897@nixpkgs.nixlore.dev>
References: <571897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571897/commits/4ec904d84e4123c173a3cd8188290409123938be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/custom-components/dwd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dwd/package.nix b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
index 18e213de1f2a..247b0d100076 100644
--- a/pkgs/servers/home-assistant/custom-components/dwd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hg1337";
   domain = "dwd";
-  version = "2026.2.0";
+  version = "2026.10.0";
 
   src = fetchFromGitHub {
     owner = "hg1337";
     repo = "homeassistant-dwd";
     rev = version;
-    hash = "sha256-dH2TRNInfbZWS0IlNtAsL4Cxg2fCtopgFILUCyNz4NE=";
+    hash = "sha256-IvOPJ4K3KYwG1Apijj2LxU4zzYv1xE2M1KC0YOjdi1Y=";
   };
 
   dependencies = [ defusedxml ];
