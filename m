From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datafusion-cli: 52.3.0 -> 52.4.0
Date: Tue, 24 Mar 2026 13:25:09 +0000
Message-ID: <503052.patch.cd566efe2d00@nixpkgs.nixlore.dev>
In-Reply-To: <503052@nixpkgs.nixlore.dev>
References: <503052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503052/commits/cd566efe2d00c2804a11fe2da596f4c6cf854823
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datafusion-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datafusion-cli/package.nix b/pkgs/by-name/da/datafusion-cli/package.nix
index 4f3fa2e2a084..3893ffa305b0 100644
--- a/pkgs/by-name/da/datafusion-cli/package.nix
+++ b/pkgs/by-name/da/datafusion-cli/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datafusion-cli";
-  version = "52.3.0";
+  version = "52.4.0";
 
   src = fetchFromGitHub {
     name = "datafusion-cli-source";
     owner = "apache";
     repo = "arrow-datafusion";
     tag = finalAttrs.version;
-    hash = "sha256-Rmhgs+sy5/j4uTT1TQ709xDKWqgUbTVJZ2aMc9AHDaM=";
+    hash = "sha256-y43XcA2YZ4KCtZVl04ztSnGP6V9tvlm5bcBq1h17Q6Y=";
   };
 
-  cargoHash = "sha256-5mOImBH0HUIY1NAVHfVTXPOa+lpBbb40RiB6b5dGLzw=";
+  cargoHash = "sha256-bE9McQq0wabjGC4eKk1WtGgkU6tPPInEMLl8M2PeEWY=";
 
   buildAndTestSubdir = "datafusion-cli";
 
