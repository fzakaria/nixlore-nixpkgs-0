From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 16 Aug 2025 06:00:37 +0000
Message-ID: <434151.patch.2fed4c1cdfcf@nixpkgs.nixlore.dev>
In-Reply-To: <434151@nixpkgs.nixlore.dev>
References: <434151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434151/commits/2fed4c1cdfcfc8922bdf55572e262a0172e72739
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index c32e542c7e50..100badeca63e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4456,7 +4456,8 @@
       ];
     "pilight" =
       ps: with ps; [
-      ]; # missing inputs: pilight
+        pilight
+      ];
     "pinecil" =
       ps: with ps; [
       ];
@@ -7505,6 +7506,7 @@
     "philips_js"
     "pi_hole"
     "picnic"
+    "pilight"
     "ping"
     "pjlink"
     "plaato"
