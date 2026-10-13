From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subjack: 3.0.0 -> 3.1.0
Date: Tue, 13 Oct 2026 05:16:47 +0000
Message-ID: <573491.patch.333d8af6375c@nixpkgs.nixlore.dev>
In-Reply-To: <573491@nixpkgs.nixlore.dev>
References: <573491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573491/commits/333d8af6375c137797e39edc9b075dc02b053bd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subjack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/subjack/package.nix b/pkgs/by-name/su/subjack/package.nix
index 8349159a72a0..54310650a112 100644
--- a/pkgs/by-name/su/subjack/package.nix
+++ b/pkgs/by-name/su/subjack/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "subjack";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "haccer";
     repo = "subjack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AHzBPtMpXy8ZG+lh7PpcvkJkdUal3ONhEQIhMVFSx+A=";
+    hash = "sha256-EVRNNPlDu1OxNU+bUUN90bH/Cg/YSR/ocIDEn3focT0=";
   };
 
-  vendorHash = "sha256-Ma4kAcMfYm1ltOaAX39j78lxaAnWq03FYyB6rnKv9y8=";
+  vendorHash = "sha256-AN+VEY+mrwf4mFTL2gdyr7zVnYgoCc719hUkuMVyzVw=";
 
   __structuredAttrs = true;
 
