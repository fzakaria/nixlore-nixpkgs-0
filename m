From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegraf: 1.40.2 -> 1.40.3
Date: Tue, 03 Nov 2026 01:38:22 +0000
Message-ID: <582507.patch.da40c9b3a147@nixpkgs.nixlore.dev>
In-Reply-To: <582507@nixpkgs.nixlore.dev>
References: <582507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582507/commits/da40c9b3a14780577cf2db5eebf5e1c37a980e88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegraf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegraf/package.nix b/pkgs/by-name/te/telegraf/package.nix
index 0241919a44b0..6493b4d924b9 100644
--- a/pkgs/by-name/te/telegraf/package.nix
+++ b/pkgs/by-name/te/telegraf/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "telegraf";
-  version = "1.40.2";
+  version = "1.40.3";
 
   subPackages = [ "cmd/telegraf" ];
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "influxdata";
     repo = "telegraf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6i9F5r5KT8JAhTw8GaTa4y6BMEb8majl+5SUhCBQuYA=";
+    hash = "sha256-341Ji3EDU09/mdqATUSCuUIYu+oHLHsYWU4FwgigyRo=";
   };
 
-  vendorHash = "sha256-u1HxOgMJYgPXtJe9wM8OyYS3Yrd/G0y2XPoKcg7kQXE=";
+  vendorHash = "sha256-AblSlCcbvECbm9GLnamh7soEKId8QQju4DGkqwdTqwk=";
   proxyVendor = true;
 
   ldflags = [
