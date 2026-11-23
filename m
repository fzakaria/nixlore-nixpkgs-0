From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 05:30:27 +0000
Message-ID: <591974.patch.5edea16ca910@nixpkgs.nixlore.dev>
In-Reply-To: <591974@nixpkgs.nixlore.dev>
References: <591974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591974/commits/5edea16ca910b138eab2fd25bdf7d14993753058
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..391bd9e45bcd 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -5037,7 +5037,8 @@
       ];
     "nature_remo" =
       ps: with ps; [
-      ]; # missing inputs: aionatureremo
+        aionatureremo
+      ];
     "neato" =
       ps: with ps; [
         pybotvac
@@ -9536,6 +9537,7 @@
     "namecheapdns"
     "nanoleaf"
     "nasweb"
+    "nature_remo"
     "neato"
     "nederlandse_spoorwegen"
     "neopool"
