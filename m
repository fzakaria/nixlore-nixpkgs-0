From: "coolGi" <me@coolgi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcvideocacher: 2026.4.4 -> 2026.4.6
Date: Mon, 20 Apr 2026 09:53:43 +0000
Message-ID: <511700.patch.3e46b466fb4a@nixpkgs.nixlore.dev>
In-Reply-To: <511700@nixpkgs.nixlore.dev>
References: <511700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511700/commits/3e46b466fb4a5b21d3a19ed7c3159a086c3e8816
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcvideocacher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
index 2eb3e99e5806..4a306b135636 100644
--- a/pkgs/by-name/vr/vrcvideocacher/package.nix
+++ b/pkgs/by-name/vr/vrcvideocacher/package.nix
@@ -14,13 +14,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "vrcvideocacher";
-  version = "2026.4.4";
+  version = "2026.4.6";
 
   src = fetchFromGitHub {
     owner = "EllyVR";
     repo = "VRCVideoCacher";
     tag = finalAttrs.version;
-    hash = "sha256-VollU7um18HYeIyXC8PzqcNbBYM3gd2JzxSql4VSFWw=";
+    hash = "sha256-0jQK/VFbiMlX9txA/FuyCLe5AADH3IzvvIffZNU5Hes=";
   };
 
   __structuredAttrs = true;
