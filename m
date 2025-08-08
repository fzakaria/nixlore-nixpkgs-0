From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant: update component packages
Date: Fri, 08 Aug 2025 05:47:19 +0000
Message-ID: <431927.patch.d1b14291873e@nixpkgs.nixlore.dev>
In-Reply-To: <431927@nixpkgs.nixlore.dev>
References: <431927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431927/commits/d1b14291873e5b9adf702ad2f6e0fb3ae6750786
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index f46d8f91a97e..3dfc19f5c018 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3698,7 +3698,8 @@
       ];
     "monarch_money" =
       ps: with ps; [
-      ]; # missing inputs: typedmonarchmoney
+        typedmonarchmoney
+      ];
     "monessen" =
       ps: with ps; [
       ];
@@ -7356,6 +7357,7 @@
     "modem_callerid"
     "modern_forms"
     "mold_indicator"
+    "monarch_money"
     "monoprice"
     "monzo"
     "moon"
