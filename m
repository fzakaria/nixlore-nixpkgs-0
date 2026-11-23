From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 17:25:26 +0000
Message-ID: <592198.patch.608d9b2063a3@nixpkgs.nixlore.dev>
In-Reply-To: <592198@nixpkgs.nixlore.dev>
References: <592198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592198/commits/608d9b2063a3facf2e46506dbf3c25a107f70e97
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..2fc10da7d408 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6453,7 +6453,8 @@
       ];
     "rituals_perfume_genie" =
       ps: with ps; [
-      ]; # missing inputs: ritualsgenie
+        ritualsgenie
+      ];
     "rmvtransport" =
       ps: with ps; [
         pyrmvtransport
@@ -9746,6 +9747,7 @@
     "ridwell"
     "ring"
     "risco"
+    "rituals_perfume_genie"
     "rmvtransport"
     "roborock"
     "roku"
