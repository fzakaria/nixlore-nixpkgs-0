From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.valetudo: 2025.12.0 -> 2026.01.1
Date: Wed, 18 Feb 2026 16:01:09 +0000
Message-ID: <491797.patch.d9fbdda83e93@nixpkgs.nixlore.dev>
In-Reply-To: <491797@nixpkgs.nixlore.dev>
References: <491797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491797/commits/d9fbdda83e93fd9631e6110fca03437cf00fdfde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/valetudo/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/valetudo/package.nix b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
index ec7076d543d4..d1b7e0717600 100644
--- a/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/valetudo/package.nix
@@ -6,13 +6,13 @@
 buildHomeAssistantComponent rec {
   owner = "Hypfer";
   domain = "valetudo";
-  version = "2025.12.0";
+  version = "2026.01.1";
 
   src = fetchFromGitHub {
     owner = "Hypfer";
     repo = "hass-valetudo";
     tag = "${version}";
-    hash = "sha256-dHrN9Bbmm3J47MRmwExZH6Mi4RvRBZdQ4R1xeCewcSc=";
+    hash = "sha256-xJ8kA+ujWuen5660GWZSo90WsHpfwQVStIheaIRxAg8=";
   };
   meta = {
     description = "Valetudo for Home Assistant";
