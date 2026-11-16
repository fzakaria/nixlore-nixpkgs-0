From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Mon, 16 Nov 2026 20:06:47 +0000
Message-ID: <589151.patch.97ab4db5ee5b@nixpkgs.nixlore.dev>
In-Reply-To: <589151@nixpkgs.nixlore.dev>
References: <589151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589151/commits/97ab4db5ee5bd39303521bd832676d2c43b446ec
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index d06b48af1952..a5803a7f5e29 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -359,7 +359,8 @@
       ];
     "any_list" =
       ps: with ps; [
-      ]; # missing inputs: aioanylist
+        aioanylist
+      ];
     "aosmith" =
       ps: with ps; [
         py-aosmith
@@ -8871,6 +8872,7 @@
     "anova"
     "anthemav"
     "anthropic"
+    "any_list"
     "aosmith"
     "apache_kafka"
     "apcupsd"
