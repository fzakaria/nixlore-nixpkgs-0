From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-view-allocations: 3.0.2 -> 3.2.0
Date: Sat, 05 Sep 2026 18:45:22 +0000
Message-ID: <560293.patch.7172ad3ef1ce@nixpkgs.nixlore.dev>
In-Reply-To: <560293@nixpkgs.nixlore.dev>
References: <560293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560293/commits/7172ad3ef1ce8b35f83d2a3df16678c5961fb66d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-view-allocations/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-view-allocations/package.nix b/pkgs/by-name/ku/kubectl-view-allocations/package.nix
index cdbbe7ed0254..646c657b4d72 100644
--- a/pkgs/by-name/ku/kubectl-view-allocations/package.nix
+++ b/pkgs/by-name/ku/kubectl-view-allocations/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kubectl-view-allocations";
-  version = "3.0.2";
+  version = "3.2.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "davidB";
     repo = "kubectl-view-allocations";
     tag = finalAttrs.version;
-    hash = "sha256-/rtHY5vgurdl9BviyLdZ/8Rii4OCRTZYRl8OXriD8NM=";
+    hash = "sha256-D1fLIFHXljGt1q8Q9Drfh+XhTfoWevG0v+RXBS4spP4=";
   };
 
-  cargoHash = "sha256-iK6oCAvFuZV7KAHHpFfxCIC5Gv7VpDIcPbBgaNLLfgM=";
+  cargoHash = "sha256-hPZhXWLK5R/EE6yzGR7MVmxDhG0yW2t7DHnGkKOxwjY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
