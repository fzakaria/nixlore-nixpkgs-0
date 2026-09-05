From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 05:16:37 +0000
Message-ID: <560111.patch.f1fb4105de6b@nixpkgs.nixlore.dev>
In-Reply-To: <560111@nixpkgs.nixlore.dev>
References: <560111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560111/commits/f1fb4105de6bb73018145ffb4626b9b3a6ac4e42
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..974a16afb6de 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4813,7 +4813,8 @@
       ];
     "nexblue" =
       ps: with ps; [
-      ]; # missing inputs: nexblue-api
+        nexblue-api
+      ];
     "nexen" =
       ps: with ps; [
       ];
@@ -8981,6 +8982,7 @@
     "netgear_lte"
     "netio"
     "network"
+    "nexblue"
     "nexia"
     "nextbus"
     "nextcloud"
