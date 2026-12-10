From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvm: 0.9.5 -> 0.9.7
Date: Thu, 10 Dec 2026 12:12:01 +0000
Message-ID: <600319.patch.56faaf28699e@nixpkgs.nixlore.dev>
In-Reply-To: <600319@nixpkgs.nixlore.dev>
References: <600319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600319/commits/56faaf28699e1e84c76b4b681f049d3608576bdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
index 73c36ff34cd3..bd39e3dab374 100644
--- a/pkgs/by-name/zv/zvm/package.nix
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "zvm";
-  version = "0.9.5";
+  version = "0.9.7";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -24,7 +24,7 @@ buildGo127Module (finalAttrs: {
     owner = "tristanisham";
     repo = "zvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-slvzX4w1ZWB2j4EHaNT/saAaeuuCNkicPut2/YNURuM=";
+    hash = "sha256-wUNefG6wjLMzlRRRm89QceGkVPe36FlwVILz5jMIuoU=";
   };
 
   vendorHash = "sha256-YIhYRq55WWcXz50DDRgMzzXNKbA16vlfKqlrgziD1qA=";
