From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] super-slicer: use explicit tag for src
Date: Sun, 01 Nov 2026 15:21:36 +0000
Message-ID: <581801.patch.f5586a160fc5@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/f5586a160fc5784baf3ab3fe456a9a4776407daf
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specify the tag for the source using fetchFromGitHub's tag argument,
rather than the more ambiguous rev argument.
---
 pkgs/by-name/su/super-slicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
index a3a74ef04580..f7d474668a31 100644
--- a/pkgs/by-name/su/super-slicer/package.nix
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -89,7 +89,7 @@ let
         owner = "supermerill";
         repo = "SuperSlicer";
         hash = versionDataSet.srcHash;
-        rev = finalAttrs.version;
+        tag = finalAttrs.version;
         fetchSubmodules = true;
       };
 
