From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 23 Nov 2026 05:08:41 +0000
Message-ID: <591966.patch.35e8368b7376@nixpkgs.nixlore.dev>
In-Reply-To: <591966@nixpkgs.nixlore.dev>
References: <591966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591966/commits/35e8368b7376ac57381edf5d753e6dd64326ca6f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 17395f607ca3..a0964ddec737 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4327,7 +4327,8 @@
       ];
     "london_air" =
       ps: with ps; [
-      ]; # missing inputs: pylondonair
+        pylondonair
+      ];
     "london_underground" =
       ps: with ps; [
         london-tube-status
@@ -9438,6 +9439,7 @@
     "logbook"
     "logger"
     "lojack"
+    "london_air"
     "london_underground"
     "lookin"
     "loqed"
