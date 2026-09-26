From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxvg: 0.0.7 -> 0.0.9
Date: Sat, 26 Sep 2026 23:51:39 +0000
Message-ID: <567282.patch.10b6c0ffd053@nixpkgs.nixlore.dev>
In-Reply-To: <567282@nixpkgs.nixlore.dev>
References: <567282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567282/commits/10b6c0ffd053522f68dedbc47dd791484d3ebd0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
index d677f9508423..499c74e9495a 100644
--- a/pkgs/by-name/ox/oxvg/package.nix
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxvg";
-  version = "0.0.7";
+  version = "0.0.9";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-x2xK37GOQOu7tdOmxUxitdpDfEXzfrJveNnbjHCeuvs=";
+    hash = "sha256-R4Ua+M5/G0Xn+o383WPcbnUOQO2bbL0GEdjIdyk1gLQ=";
   };
 
-  cargoHash = "sha256-NYMf4enipgr1dsiJMsSRpWHRi3BVDH92WRmYDOfmXVU=";
+  cargoHash = "sha256-RQOWxtXpGfZ25owVQL/IwQx3ndzucXR5IWLIvB8qPfs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
