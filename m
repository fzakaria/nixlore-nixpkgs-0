From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Tue, 11 Aug 2026 04:45:56 +0000
Message-ID: <551347.patch.02c0c555fcb5@nixpkgs.nixlore.dev>
In-Reply-To: <551347@nixpkgs.nixlore.dev>
References: <551347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551347/commits/02c0c555fcb52e0eb42d805416e1daa4ca5ebdf2
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index e7011b8d99c0..9b957688b13c 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2567,7 +2567,8 @@
       ];
     "harman_luxury" =
       ps: with ps; [
-      ]; # missing inputs: aioharmanluxury
+        aioharmanluxury
+      ];
     "harmony" =
       ps: with ps; [
         aioharmony
@@ -8359,6 +8360,7 @@
     "hanna"
     "hardkernel"
     "hardware"
+    "harman_luxury"
     "harmony"
     "hassio"
     "hddtemp"
