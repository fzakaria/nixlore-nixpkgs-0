From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensplat: add `_81reap` as maintainer
Date: Mon, 16 Nov 2026 22:00:54 +0000
Message-ID: <589194.patch.abae083d0d34@nixpkgs.nixlore.dev>
In-Reply-To: <589194@nixpkgs.nixlore.dev>
References: <589194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589194/commits/abae083d0d34ebc8f53e2497aa9f29db0e202bcb
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensplat/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index d37a318bfac6..af856ddc5b56 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -146,9 +146,10 @@ stdenv'.mkDerivation (finalAttrs: {
       # vendored+modified gsplat
       lib.licenses.asl20
     ];
-    maintainers = [
-      lib.maintainers.jcaesar
-      lib.maintainers.LunNova
+    maintainers = with lib.maintainers; [
+      _81reap
+      jcaesar
+      LunNova
     ];
     platforms = lib.platforms.linux ++ lib.optionals (!cudaSupport) lib.platforms.darwin;
   };
