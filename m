From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undock: 0.14.1 -> 0.15.0
Date: Sun, 22 Nov 2026 21:19:01 +0000
Message-ID: <591859.patch.e901e6aea527@nixpkgs.nixlore.dev>
In-Reply-To: <591859@nixpkgs.nixlore.dev>
References: <591859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591859/commits/e901e6aea527edd69b503f5081199f541916d4b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
index 5c2a171a8a39..206667e09445 100644
--- a/pkgs/by-name/un/undock/package.nix
+++ b/pkgs/by-name/un/undock/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "undock";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "crazy-max";
     repo = "undock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QL4HcC8Tkbp6UQ/UuShfV2LlYCAhj4UnL8BvdpeRH0U=";
+    hash = "sha256-bdX9YITBesMioiWp3irI4+yJRMhzbu//neso6oANcLA=";
   };
 
   vendorHash = null;
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     # On Go 1.27 the vendored x/net v0.54.0 wraps the standard library's
     # HTTP/2, which lacks http2.TrailerPrefix, so the vendored grpc v1.80.0
     # fails to compile. http2legacy keeps x/net's own implementation.
-    "http2legacy" # fix for v0.14.1 - upstream main branch already has the fix
+    "http2legacy" # fix for v0.15.0 - upstream main branch already has the fix
   ];
 
   env.CGO_ENABLED = 0;
