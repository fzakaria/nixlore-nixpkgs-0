From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sun, 22 Nov 2026 23:31:00 +0000
Message-ID: <591903.patch.f530b9ddc9cd@nixpkgs.nixlore.dev>
In-Reply-To: <591903@nixpkgs.nixlore.dev>
References: <591903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591903/commits/f530b9ddc9cd2573e4f7b481633fddc5b0cc276a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..f88e0b31e1e0 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3294,7 +3294,8 @@
       ];
     "ialarm" =
       ps: with ps; [
-      ]; # missing inputs: pyasyncialarm
+        pyasyncialarm
+      ];
     "iammeter" =
       ps: with ps; [
         iammeter
@@ -9310,6 +9311,7 @@
     "hydrawise"
     "hyperion"
     "hypontech"
+    "ialarm"
     "iaqualink"
     "ibeacon"
     "icloud"
