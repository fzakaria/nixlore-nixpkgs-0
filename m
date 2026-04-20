From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gickup: 0.10.39 -> 0.10.40
Date: Mon, 20 Apr 2026 07:54:04 +0000
Message-ID: <511675.patch.18eedbf9bf47@nixpkgs.nixlore.dev>
In-Reply-To: <511675@nixpkgs.nixlore.dev>
References: <511675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511675/commits/18eedbf9bf47d0338a760b63fc48e0bb512cd78f
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cooperspencer/gickup/releases/tag/v0.10.40
---
 pkgs/by-name/gi/gickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gickup/package.nix b/pkgs/by-name/gi/gickup/package.nix
index d41181b18ee1..96d93a8ec284 100644
--- a/pkgs/by-name/gi/gickup/package.nix
+++ b/pkgs/by-name/gi/gickup/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gickup";
-  version = "0.10.39";
+  version = "0.10.40";
 
   src = fetchFromGitHub {
     owner = "cooperspencer";
     repo = "gickup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aalt/oiNzV2a8Ix/ruL4r3q0W1EY1UTe9IVPWNL+lLA=";
+    hash = "sha256-/hdCgo09sMbwbF3E5vOEuyYXF/qm0H/79cDuQOlFy/Y=";
   };
 
-  vendorHash = "sha256-Xtreh7nHovBYh0PnFYn2VuYGN8GQSmy6EPnZnHSdt/o=";
+  vendorHash = "sha256-9t+rjK385Co6RKeihxJprGJz0SjzKFSKNix2Sq0ZlSg=";
 
   ldflags = [ "-X main.version=${finalAttrs.version}" ];
 
