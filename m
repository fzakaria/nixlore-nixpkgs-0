From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svu: 3.4.1 -> 3.4.4
Date: Sat, 14 Nov 2026 21:55:46 +0000
Message-ID: <588371.patch.c2d5cac230ef@nixpkgs.nixlore.dev>
In-Reply-To: <588371@nixpkgs.nixlore.dev>
References: <588371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588371/commits/c2d5cac230ef1fe0a8ffd5dfef6565f46f6e5877
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svu/package.nix b/pkgs/by-name/sv/svu/package.nix
index d8f3bd569552..af2e03aba2be 100644
--- a/pkgs/by-name/sv/svu/package.nix
+++ b/pkgs/by-name/sv/svu/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "svu";
-  version = "3.4.1";
+  version = "3.4.4";
 
   src = fetchFromGitHub {
     owner = "caarlos0";
     repo = "svu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uU5/BZA5EcIlzwoG42ZjQAkSec1hZ76pTUhK4n7bxBA=";
+    hash = "sha256-q2nHstQKJOr8khoY26iUwMmW9ng9xBvRwJ3H6mUir4M=";
   };
 
-  vendorHash = "sha256-qRnPj4Hnf+MH96J4oYRCDBqVthHmnAoNt0CUVZZv0CI=";
+  vendorHash = "sha256-mvYZ4dh4LuPy58IlGnIRwqIp99x99TEzFJmOmh+yPdc=";
 
   ldflags = [
     "-s"
