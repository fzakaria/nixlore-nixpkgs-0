From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 17 Nov 2026 17:09:01 +0000
Message-ID: <589584.patch.d6fb4b860eb2@nixpkgs.nixlore.dev>
In-Reply-To: <589584@nixpkgs.nixlore.dev>
References: <589584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589584/commits/d6fb4b860eb289281570abbaffba9a2426e6ad6c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index aab0a5cbef3a..3c27fba808dc 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2892,7 +2892,8 @@
       ];
     "haven_iaq" =
       ps: with ps; [
-      ]; # missing inputs: haveniaq
+        haveniaq
+      ];
     "hddtemp" =
       ps: with ps; [
       ];
@@ -9229,6 +9230,7 @@
     "harman_luxury"
     "harmony"
     "hassio"
+    "haven_iaq"
     "hddtemp"
     "hdfury"
     "hdmi_cec"
