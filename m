From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pwru: add miniharinn as a maintainer
Date: Fri, 27 Mar 2026 19:28:36 +0000
Message-ID: <504211.patch.dcbfa10fb8a7@nixpkgs.nixlore.dev>
In-Reply-To: <504211@nixpkgs.nixlore.dev>
References: <504211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504211/commits/dcbfa10fb8a77425d11a38f76f5b90e781b0ad16
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwru/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwru/package.nix b/pkgs/by-name/pw/pwru/package.nix
index caf7b78138c1..92e0bf0862d6 100644
--- a/pkgs/by-name/pw/pwru/package.nix
+++ b/pkgs/by-name/pw/pwru/package.nix
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = null;
-  
+
   subPackages = [ "." ];
 
   nativeBuildInputs = [ clang ];
@@ -45,7 +45,10 @@ buildGoModule (finalAttrs: {
     description = "eBPF-based Linux kernel networking debugger";
     homepage = "https://github.com/cilium/pwru";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [
+      nickcao
+      miniharinn
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "pwru";
   };
