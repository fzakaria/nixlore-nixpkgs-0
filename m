From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 07 Jun 2026 03:28:56 +0000
Message-ID: <529010.patch.6fee000314eb@nixpkgs.nixlore.dev>
In-Reply-To: <529010@nixpkgs.nixlore.dev>
References: <529010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529010/commits/6fee000314eb39ddac18ae9ce3009ff8a7122c8f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 71b1cac92d68..fcfa856264e4 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1207,7 +1207,8 @@
       ];
     "data_grand_lyon" =
       ps: with ps; [
-      ]; # missing inputs: data-grand-lyon-ha
+        data-grand-lyon-ha
+      ];
     "datadog" =
       ps: with ps; [
         datadog
@@ -7881,6 +7882,7 @@
     "crownstone"
     "cync"
     "daikin"
+    "data_grand_lyon"
     "datadog"
     "date"
     "datetime"
