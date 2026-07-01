From: "Kaveh Ranjbar" <kaveh@kaveh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whisper-cli: 0.210.1 -> 0.211.0
Date: Wed, 01 Jul 2026 13:43:02 +0000
Message-ID: <537432.patch.765e8e33c776@nixpkgs.nixlore.dev>
In-Reply-To: <537432@nixpkgs.nixlore.dev>
References: <537432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432/commits/765e8e33c776cb3ef417b272af2325015afc0fea
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.210.1 tag was withdrawn upstream and its release assets now 404, so this
PR as it stood could not build for a reviewer. 0.211.0 is the current release.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/wh/whisper-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cli/package.nix b/pkgs/by-name/wh/whisper-cli/package.nix
index 7e679c3e8346..8f1c985ef55e 100644
--- a/pkgs/by-name/wh/whisper-cli/package.nix
+++ b/pkgs/by-name/wh/whisper-cli/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "whisper-cli";
-  version = "0.210.1";
+  version = "0.211.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "whisper-sec";
     repo = "whisper-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W4w8uWkAP91X/XksrLkZImlXRn5/tlegd0U1SZN4ldc=";
+    hash = "sha256-mTq2M05ILi3aJ7yROoyZz3nx8tvqWAgG44Ty77tDsq8=";
   };
 
-  vendorHash = "sha256-igwMhV0vG+B6BzMWaJS1EkmigJZpKXDpi1Y06wENHn0=";
+  vendorHash = "sha256-0il3bPeRFbZG8JOoM/usJtkafW4QpYxCYvW/eYX3hvo=";
 
   subPackages = [ "cmd/whisper" ];
 
