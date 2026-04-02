From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datafusion-cli: 52.4.0 -> 53.0.0
Date: Thu, 02 Apr 2026 20:29:42 +0000
Message-ID: <506118.patch.1432aca51c69@nixpkgs.nixlore.dev>
In-Reply-To: <506118@nixpkgs.nixlore.dev>
References: <506118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506118/commits/1432aca51c6978f686916e559f0a09108b3f6545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datafusion-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datafusion-cli/package.nix b/pkgs/by-name/da/datafusion-cli/package.nix
index 3893ffa305b0..39546f2cb7a7 100644
--- a/pkgs/by-name/da/datafusion-cli/package.nix
+++ b/pkgs/by-name/da/datafusion-cli/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datafusion-cli";
-  version = "52.4.0";
+  version = "53.0.0";
 
   src = fetchFromGitHub {
     name = "datafusion-cli-source";
     owner = "apache";
     repo = "arrow-datafusion";
     tag = finalAttrs.version;
-    hash = "sha256-y43XcA2YZ4KCtZVl04ztSnGP6V9tvlm5bcBq1h17Q6Y=";
+    hash = "sha256-DYNKYE8+rh/hkHpWnBl9C7licTst7WxNOV812vPXiQs=";
   };
 
-  cargoHash = "sha256-bE9McQq0wabjGC4eKk1WtGgkU6tPPInEMLl8M2PeEWY=";
+  cargoHash = "sha256-bMa8bcvD12lLf7/Kj0rcaFbzOa8nlTWkVsVzMbdRCXw=";
 
   buildAndTestSubdir = "datafusion-cli";
 
