From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuum: 0.27.3 -> 0.27.4
Date: Thu, 10 Dec 2026 19:00:00 +0000
Message-ID: <600460.patch.eb64f48aa6d6@nixpkgs.nixlore.dev>
In-Reply-To: <600460@nixpkgs.nixlore.dev>
References: <600460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600460/commits/eb64f48aa6d6bc0e0d82c2c763900b6c29a000be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docuum/package.nix b/pkgs/by-name/do/docuum/package.nix
index c5672db52d71..af94018b48ea 100644
--- a/pkgs/by-name/do/docuum/package.nix
+++ b/pkgs/by-name/do/docuum/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "docuum";
-  version = "0.27.3";
+  version = "0.27.4";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "docuum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-asK8vA8J0kUZQ1ntyrKXlpqhwTT0pkcsw6XYpi6lPtU=";
+    hash = "sha256-iPQdYOX4Unm8j3yJTNVR15WtNJbh3xVj17yaeknUins=";
   };
 
-  cargoHash = "sha256-fWc34Iqc1oPbUIDSknfLV8rH0UDdv0c8w/d4FASwv4k=";
+  cargoHash = "sha256-D9vrsR6B20yq7tqDvfzfV1fn6Fr8xIkzZmKo37yTyTs=";
 
   checkFlags = [
     # fails, no idea why
