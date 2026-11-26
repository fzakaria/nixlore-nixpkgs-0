From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proc-cli: 2.4.0 -> 2.5.0
Date: Thu, 26 Nov 2026 10:25:22 +0000
Message-ID: <593540.patch.4361f47763b7@nixpkgs.nixlore.dev>
In-Reply-To: <593540@nixpkgs.nixlore.dev>
References: <593540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593540/commits/4361f47763b7482f59fdc10167d3ae2646d1d4f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proc-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proc-cli/package.nix b/pkgs/by-name/pr/proc-cli/package.nix
index 3e3249df4664..52f61a69a331 100644
--- a/pkgs/by-name/pr/proc-cli/package.nix
+++ b/pkgs/by-name/pr/proc-cli/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proc-cli";
-  version = "2.4.0";
+  version = "2.5.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "yazeed";
     repo = "proc-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pG3kioWjEI9AQ1D+lHW2xtwQCUqerpdMCizx3gG2SPs=";
+    hash = "sha256-msIAhJOSD2tEXkqQD4+Bj11yiR4q6ShHkbsbtC0S23Q=";
   };
 
-  cargoHash = "sha256-Eg+86S2XuitFh5UA3wh7p3kTEnqwWuiR2UnsR+TAzXs=";
+  cargoHash = "sha256-WbluSwCzU+gQnQ3rAR2LGG4/DyeTnb6UEfzOLNsX0Rk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
