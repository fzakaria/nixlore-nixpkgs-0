From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.135.0 -> 1.138.0
Date: Thu, 10 Dec 2026 08:17:17 +0000
Message-ID: <600228.patch.9433cb28d562@nixpkgs.nixlore.dev>
In-Reply-To: <600228@nixpkgs.nixlore.dev>
References: <600228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600228/commits/9433cb28d5622d64d3817d49a7122a83d607de35
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gitlab-org/cli/-/compare/v1.135.0...v1.138.0

Changelog: https://gitlab.com/gitlab-org/cli/-/releases/v1.138.0
---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 2105e8ea3086..339582053721 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.135.0";
+  version = "1.138.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rXIR2viEFniE7baiu66Dv+snR+E15P+K7LQxBdL1bIo=";
+    hash = "sha256-zM2vdouF4Dsk6qF0BduXSz6G8QAqlRlATFTvhZ6LCeg=";
   };
 
-  vendorHash = "sha256-67uotOhkwwO/NwYuvQFB+CsMXrtZsB10Lb5JTxvsVPM=";
+  vendorHash = "sha256-aJYUqHgLA5a7dGPxHHCKEnvzrMG2x3sU3Qikn61N58A=";
 
   ldflags = [
     "-s"
