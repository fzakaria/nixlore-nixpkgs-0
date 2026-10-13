From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 13 Oct 2026 03:31:07 +0000
Message-ID: <573470.patch.bb4f9e92e2bd@nixpkgs.nixlore.dev>
In-Reply-To: <573470@nixpkgs.nixlore.dev>
References: <573470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573470/commits/bb4f9e92e2bdba017bd64304e8fd1636fba7f883
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae639f78cc9e..7900cf0eebcd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6973,7 +6973,8 @@
       ];
     "sunsynk" =
       ps: with ps; [
-      ]; # missing inputs: sunsynk-api-client
+        sunsynk-api-client
+      ];
     "sunweg" =
       ps: with ps; [
       ];
@@ -9399,6 +9400,7 @@
     "suez_water"
     "sun"
     "sunricher_dali"
+    "sunsynk"
     "sunweg"
     "supla"
     "surepetcare"
