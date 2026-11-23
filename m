From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegraf: 1.40.3 -> 1.40.4
Date: Mon, 23 Nov 2026 22:54:53 +0000
Message-ID: <592311.patch.1e55872c745f@nixpkgs.nixlore.dev>
In-Reply-To: <592311@nixpkgs.nixlore.dev>
References: <592311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592311/commits/1e55872c745f4dd930caf11326add3fd508a614d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegraf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegraf/package.nix b/pkgs/by-name/te/telegraf/package.nix
index 5075c29a2ec4..5261008b1f47 100644
--- a/pkgs/by-name/te/telegraf/package.nix
+++ b/pkgs/by-name/te/telegraf/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "telegraf";
-  version = "1.40.3";
+  version = "1.40.4";
 
   subPackages = [ "cmd/telegraf" ];
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "influxdata";
     repo = "telegraf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-341Ji3EDU09/mdqATUSCuUIYu+oHLHsYWU4FwgigyRo=";
+    hash = "sha256-/PjEL1rxGFJgE3Jh2D4vj1KFGdJJb0gnmFiFSrLIx5E=";
   };
 
-  vendorHash = "sha256-AblSlCcbvECbm9GLnamh7soEKId8QQju4DGkqwdTqwk=";
+  vendorHash = "sha256-oKnDXoTBrVl3qrdhl94MfW/Xj0JN5VXC15eCOOd3pO0=";
   proxyVendor = true;
 
   ldflags = [
