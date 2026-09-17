From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipexer: 2.0.0 -> 2.1.0
Date: Thu, 17 Sep 2026 09:17:21 +0000
Message-ID: <564147.patch.48fd5bca659f@nixpkgs.nixlore.dev>
In-Reply-To: <564147@nixpkgs.nixlore.dev>
References: <564147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564147/commits/48fd5bca659fe062eb57a67ccffe90801533db00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sipexer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sipexer/package.nix b/pkgs/by-name/si/sipexer/package.nix
index c74cae4fb072..a65de8143f1c 100644
--- a/pkgs/by-name/si/sipexer/package.nix
+++ b/pkgs/by-name/si/sipexer/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sipexer";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "miconda";
     repo = "sipexer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-I3Z0CK2XtKf+BXiHmLfVusCHVNN45Ej0hHOf/Csz+3w=";
+    hash = "sha256-IOYXhzwvEMeiBl7Fx+f0iBOTQIURP7FU4UxcVFSauH4=";
   };
 
   vendorHash = "sha256-q2uNqKZc6Zye7YimPDrg40o68Fo4ux4fygjVjJdhqQU=";
