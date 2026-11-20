From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tork: 0.5.0 -> 0.5.1
Date: Fri, 20 Nov 2026 23:42:31 +0000
Message-ID: <591072.patch.b7ca24263b61@nixpkgs.nixlore.dev>
In-Reply-To: <591072@nixpkgs.nixlore.dev>
References: <591072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591072/commits/b7ca24263b61832ec65ca328d7b9f6d0d4bd56ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tork/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
index ad4c6af2d9e1..d72a65effde2 100644
--- a/pkgs/by-name/to/tork/package.nix
+++ b/pkgs/by-name/to/tork/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "tork";
-  version = "0.5.0";
+  version = "0.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "melqtx";
     repo = "tork";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l8U7h8X9NhMIdnNYXgJIfd/b03GZzbvIGLo0mrcJucU=";
+    hash = "sha256-rQ8Ms/+Saa01cLXV2LxCkMhWWudVev9+QzdkQbio8B8=";
   };
 
   vendorHash = "sha256-gQLqY3trLGP/2teQlR+px+/iIKyzEs90pi52ufRXufc=";
