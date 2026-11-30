From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-acp: 0.0.34 -> 0.0.35
Date: Mon, 30 Nov 2026 06:27:04 +0000
Message-ID: <595407.patch.ade02cca07d1@nixpkgs.nixlore.dev>
In-Reply-To: <595407@nixpkgs.nixlore.dev>
References: <595407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595407/commits/ade02cca07d101f0657a878b796d99e42b8236af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pi-acp/package.nix b/pkgs/by-name/pi/pi-acp/package.nix
index 4489d977c1a1..3dd02e2edea7 100644
--- a/pkgs/by-name/pi/pi-acp/package.nix
+++ b/pkgs/by-name/pi/pi-acp/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "pi-acp";
-  version = "0.0.34";
+  version = "0.0.35";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,10 +18,10 @@ buildNpmPackage (finalAttrs: {
     owner = "svkozak";
     repo = "pi-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QRwxOtTZOY+Np3PkAoy2o2PrUzEqjItM/372sCPlSMo=";
+    hash = "sha256-/5ga4YEi5GZ95ru+9gDpXp9iWVqmLeInIHddskO4uXg=";
   };
 
-  npmDepsHash = "sha256-BvLNtFfp1cMVjzWcMRSdhTqiJrTfbFoUbWkkPW9200o=";
+  npmDepsHash = "sha256-BtLtlL0zpoOzN094Wf9GZrpfQm4eVpcITzMxfEeMpKI=";
 
   postPatch = ''
     # Run pi from nixpkgs unless PI_ACP_PI_COMMAND says otherwise. In the source rather than a
