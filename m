From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 07 Jun 2026 03:15:48 +0000
Message-ID: <529009.patch.b98a390be27b@nixpkgs.nixlore.dev>
In-Reply-To: <529009@nixpkgs.nixlore.dev>
References: <529009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529009/commits/b98a390be27bc004003017c9cfad654ed9ddece9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index ae44c39ba6aa..6e319170d806 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1009,7 +1009,8 @@
       ];
     "cielo_home" =
       ps: with ps; [
-      ]; # missing inputs: cielo-connect-api
+        cielo-connect-api
+      ];
     "cisco_ios" =
       ps: with ps; [
         pexpect
@@ -7850,6 +7851,7 @@
     "cert_expiry"
     "chacon_dio"
     "chess_com"
+    "cielo_home"
     "citybikes"
     "clicksend_tts"
     "climate"
