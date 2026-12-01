From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] act: 0.2.98 -> 0.2.99
Date: Tue, 01 Dec 2026 08:36:41 +0000
Message-ID: <596013.patch.0f8281d81af6@nixpkgs.nixlore.dev>
In-Reply-To: <596013@nixpkgs.nixlore.dev>
References: <596013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596013/commits/0f8281d81af633f08c612856e6c59cf36a649d21
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nektos/act/compare/v0.2.98...v0.2.99

Changelog: https://github.com/nektos/act/releases/tag/v0.2.99
---
 pkgs/by-name/ac/act/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index afefaa14052a..f4c3d96f9ebf 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "act";
-  version = "0.2.98";
+  version = "0.2.99";
 
   src = fetchFromGitHub {
     owner = "nektos";
     repo = "act";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lKQF3+jFiJETpzmeackmqDIaNYeFJ7aedxf8H72E5xA=";
+    hash = "sha256-tXfxzDtd45TRNv+sOxyQ3otPAKJu1siuBA9Zy5C+sIw=";
   };
 
-  vendorHash = "sha256-swbESCLfvFlfpzVDhECGbwmrs8g3GgFisLJXfraytro=";
+  vendorHash = "sha256-qxR/rveiXZAqtQfapqtcW81QlJxvQdn+Hv3VGpcSPyA=";
 
   doCheck = false;
 
