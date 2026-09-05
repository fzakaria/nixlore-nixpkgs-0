From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component packages
Date: Sat, 05 Sep 2026 05:25:38 +0000
Message-ID: <560115.patch.9911223d7074@nixpkgs.nixlore.dev>
In-Reply-To: <560115@nixpkgs.nixlore.dev>
References: <560115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560115/commits/9911223d707413d785f052f6a159006206a6fa4c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 4fa0fa04b601..aa09f520869e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -6208,8 +6208,9 @@
       ps: with ps; [
         aiohasupervisor
         aiousbwatcher
+        samsung-exlink
         serialx
-      ]; # missing inputs: samsung-exlink
+      ];
     "samsung_infrared" =
       ps: with ps; [
         infrared-protocols
@@ -9177,6 +9178,7 @@
     "rympro"
     "sabnzbd"
     "saj"
+    "samsung_exlink"
     "samsung_infrared"
     "samsungtv"
     "sanix"
