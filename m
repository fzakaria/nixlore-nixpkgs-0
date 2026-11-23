From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 05:24:49 +0000
Message-ID: <591973.patch.ef0dba3dd3c7@nixpkgs.nixlore.dev>
In-Reply-To: <591973@nixpkgs.nixlore.dev>
References: <591973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591973/commits/ef0dba3dd3c7d9a5ac0f2c77c083e89d90764371
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..7c5c85a89939 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4665,7 +4665,8 @@
       ];
     "mijn_farmad_apotheek" =
       ps: with ps; [
-      ]; # missing inputs: aiofarmad
+        aiofarmad
+      ];
     "mijndomein_energie" =
       ps: with ps; [
       ];
@@ -9488,6 +9489,7 @@
     "microsoft"
     "midea"
     "miele"
+    "mijn_farmad_apotheek"
     "mikrotik"
     "mill"
     "min_max"
