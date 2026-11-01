From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todoist: 0.24.0 -> 0.25.0
Date: Sun, 01 Nov 2026 09:07:18 +0000
Message-ID: <581683.patch.60f052a7a2eb@nixpkgs.nixlore.dev>
In-Reply-To: <581683@nixpkgs.nixlore.dev>
References: <581683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581683/commits/60f052a7a2eb2ed85073dc8af3940db7b05e25d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoist/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/todoist/package.nix b/pkgs/by-name/to/todoist/package.nix
index eee43d18b738..2e5b44cd1070 100644
--- a/pkgs/by-name/to/todoist/package.nix
+++ b/pkgs/by-name/to/todoist/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "todoist";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "sachaos";
     repo = "todoist";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Q3sqgqN4xUGeVmncEAGDker6tau8h30zBPEjgLSxazI=";
+    sha256 = "sha256-hTZELPYcsCgW3zEc07PeXyNZTRsf5lgFA53XlEdQek0=";
   };
 
-  vendorHash = "sha256-eVB5k/Z5Z6SsPqySPm4xZIh07c9xbijImRk8zdvY6tA=";
+  vendorHash = "sha256-W+w8+4JP12GEJJyhetQIuPzFIIGhTh1r/nslLw+dnIc=";
 
   doCheck = false;
 
