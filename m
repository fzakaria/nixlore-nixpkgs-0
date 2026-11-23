From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 21:29:19 +0000
Message-ID: <592274.patch.90c15596c1b0@nixpkgs.nixlore.dev>
In-Reply-To: <592274@nixpkgs.nixlore.dev>
References: <592274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592274/commits/90c15596c1b0b2d9a122b321dd9aa8641ce9be49
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae3fb74607fa..c173967cab4d 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6686,7 +6686,8 @@
     "sensecap_lorawan" =
       ps: with ps; [
         lorawan-connection
-      ]; # missing inputs: sensecap-lorawan
+        sensecap-lorawan
+      ];
     "sensibo" =
       ps: with ps; [
         pysensibo
@@ -9779,6 +9780,7 @@
     "season"
     "select"
     "sense"
+    "sensecap_lorawan"
     "sensibo"
     "sensirion_ble"
     "sensor"
