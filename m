From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmux: 0.10.0 -> 0.11.0
Date: Sat, 05 Dec 2026 15:37:25 +0000
Message-ID: <597976.patch.086c1e32b871@nixpkgs.nixlore.dev>
In-Reply-To: <597976@nixpkgs.nixlore.dev>
References: <597976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597976/commits/086c1e32b871e1a00938b3242cbf243d10fa73dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmux/package.nix b/pkgs/by-name/rm/rmux/package.nix
index f0dc94b0573d..86b5ba9b96cb 100644
--- a/pkgs/by-name/rm/rmux/package.nix
+++ b/pkgs/by-name/rm/rmux/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmux";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "Helvesec";
     repo = "rmux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YHWCUP5NvzWCDLIYDLSV0a7VWc6B2sFZ0EwzRwAYX3g=";
+    hash = "sha256-8jHArqllyr+NYZerPBdcHuwttN8wGzwc5PqrzeCRlxg=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-vgd9oduIFSCezuqWcGazcyqjluhFmNnm0jWJwPgYux0=";
+  cargoHash = "sha256-RlAsnXSBqAp2fCBePdB9TrnqWe0HYBNu08TSc1ws0vc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
