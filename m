From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Thu, 22 Oct 2026 03:19:07 +0000
Message-ID: <577168.patch.deda2f206f8a@nixpkgs.nixlore.dev>
In-Reply-To: <577168@nixpkgs.nixlore.dev>
References: <577168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577168/commits/deda2f206f8a4de0cd9241e8c8cd1d833477d02e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 0e5b77d2585c..7dddd1624106 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -887,7 +887,8 @@
       ];
     "broadlink" =
       ps: with ps; [
-      ]; # missing inputs: broadlink-async
+        broadlink-async
+      ];
     "brother" =
       ps: with ps; [
         brother
@@ -8555,6 +8556,7 @@
     "brands"
     "braviatv"
     "bring"
+    "broadlink"
     "brother"
     "brottsplatskartan"
     "brunt"
