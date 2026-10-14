From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Wed, 14 Oct 2026 03:06:39 +0000
Message-ID: <573860.patch.90af51398c74@nixpkgs.nixlore.dev>
In-Reply-To: <573860@nixpkgs.nixlore.dev>
References: <573860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573860/commits/90af51398c74b45cbff2744639d7e17571512df9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 7cbe0fba8934..055e5b5c9cf5 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -7274,7 +7274,8 @@
       ];
     "theben_conexa" =
       ps: with ps; [
-      ]; # missing inputs: theben-conexa-smgw
+        theben-conexa-smgw
+      ];
     "thermador" =
       ps: with ps; [
       ];
@@ -9440,6 +9441,7 @@
     "tesla_wall_connector"
     "tessie"
     "text"
+    "theben_conexa"
     "thermobeacon"
     "thermopro"
     "thethingsnetwork"
