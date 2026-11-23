From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 05:59:12 +0000
Message-ID: <591982.patch.45c3e839714f@nixpkgs.nixlore.dev>
In-Reply-To: <591982@nixpkgs.nixlore.dev>
References: <591982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591982/commits/45c3e839714f9dcbc898b9913172ac33c0d00fbd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 6d9afb5074c0..e9d5e01bc207 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6257,7 +6257,8 @@
       ];
     "rainbowminer" =
       ps: with ps; [
-      ]; # missing inputs: rainbowminer-api-client
+        rainbowminer-api-client
+      ];
     "rainforest_eagle" =
       ps: with ps; [
         aioeagle
@@ -9706,6 +9707,7 @@
     "radio_frequency"
     "radiotherm"
     "rainbird"
+    "rainbowminer"
     "rainforest_eagle"
     "rainforest_raven"
     "rainmachine"
