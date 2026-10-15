From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-workspace-icons: 1.2.0 -> 1.4.0
Date: Thu, 15 Oct 2026 11:01:43 +0000
Message-ID: <574410.patch.b177280b26a4@nixpkgs.nixlore.dev>
In-Reply-To: <574410@nixpkgs.nixlore.dev>
References: <574410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574410/commits/b177280b26a4c8cc432b79f6ce50fe59c3211a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-applet-workspace-icons/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
index 28a88823b0c1..c2ecbc183fd5 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-applet-workspace-icons";
-  version = "1.2.0";
+  version = "1.4.0";
 
   __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "crocodile";
     repo = "cosmic-ext-applet-workspace-icons";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gJfT7GpTRVlSJVHnEm4ezaWmJpObVz3Sjkd0ELYZQU4=";
+    hash = "sha256-h2XGWn/bGVe4KfPYiNcwAyJ3/gI0Tjc2NtqustASJhM=";
   };
 
-  cargoHash = "sha256-fuCmcnGKY/AjovGSBbrnifXY6iiWyXaPM0YmSqn2P4E=";
+  cargoHash = "sha256-5Jy3+dG5jc3ABIAwrjfZfyaZkoMuh9weeUzpIWiewB4=";
 
   nativeBuildInputs = [
     libcosmicAppHook
