From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nezha-agent: 2.5.0 -> 2.5.2
Date: Thu, 10 Dec 2026 21:14:05 +0000
Message-ID: <600501.patch.36360b1190fa@nixpkgs.nixlore.dev>
In-Reply-To: <600501@nixpkgs.nixlore.dev>
References: <600501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600501/commits/36360b1190fa4cc3d04eb051516897f8764362de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index 40a784c0fa56..e5322dacb966 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.5.0";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DW82DWoUTPfT/yGiim++uAwBpOdIZpgs1bo9DKKtjzY=";
+    hash = "sha256-n+YY+Wf/WZrrQR0RljwDyB8blqnnl39Sc5LbDeHrSy4=";
   };
 
-  vendorHash = "sha256-/P2emb7AgKQz7tOnnsKm5udmxduqgdbYB97x6QkdDBU=";
+  vendorHash = "sha256-Kvp7rxx70bOjsNB0uz3egIHz4e7O/5dYTfOeMexzOdI=";
 
   ldflags = [
     "-s"
