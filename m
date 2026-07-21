From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rego-query: 0.0.14 -> 0.0.16
Date: Tue, 21 Jul 2026 03:34:33 +0000
Message-ID: <544059.patch.4c22c11cedc3@nixpkgs.nixlore.dev>
In-Reply-To: <544059@nixpkgs.nixlore.dev>
References: <544059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544059/commits/4c22c11cedc38c4fba49da2c2979aeb4cb523950
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~charles/rq/tree/master/item/CHANGELOG.md
---
 pkgs/by-name/re/rego-query/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rego-query/package.nix b/pkgs/by-name/re/rego-query/package.nix
index d7a5f0cf5ab8..ea546d336659 100644
--- a/pkgs/by-name/re/rego-query/package.nix
+++ b/pkgs/by-name/re/rego-query/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rego-query";
-  version = "0.0.14";
+  version = "0.0.16";
 
   src = fetchFromSourcehut {
     owner = "~charles";
     repo = "rq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SZnbjPiXW6mw3abyL2475sNq3s5Jw12D9ZqbLfvaHN8=";
+    hash = "sha256-MTUuNIw8HD9LV/Q678M1xH7VzKViwMkPlz/LicLMNWY=";
   };
 
-  vendorHash = "sha256-fOq62QRx7BoE7RJielTnu1dtvkLy2FkzG59uuMQVLc4=";
+  vendorHash = "sha256-APmEsnfJ07ENzdIebrfNPSxypzTuRpCNhTvNK9n1Gmk=";
 
   subPackages = [ "cmd/rq" ];
 
@@ -36,6 +36,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://sr.ht/~charles/rq";
     changelog = "https://git.sr.ht/~charles/rq/tree/${finalAttrs.src.rev}/item/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ refi64 ];
+    maintainers = with lib.maintainers; [
+      refi64
+      push-f
+    ];
   };
 })
