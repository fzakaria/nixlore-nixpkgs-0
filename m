From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-root: 0.16.0 -> 1.0.1
Date: Wed, 06 May 2026 19:21:10 +0000
Message-ID: <517415.patch.3f2fb8c3380a@nixpkgs.nixlore.dev>
In-Reply-To: <517415@nixpkgs.nixlore.dev>
References: <517415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517415/commits/3f2fb8c3380ad67e19a98d0080a1678ef76e90e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-root/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 2033398e6245..a9a5c36aa21d 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "u-root";
-  version = "0.16.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "u-root";
     repo = "u-root";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QHLVkQJkgTSB9a/QLgl4SKrWje0OhtBpa56zGQK8m+o=";
+    hash = "sha256-r8ilfAozDbhyB8WkPFxcbmHqGlK93yGiYd637ygEaIA=";
   };
 
   vendorHash = null;
