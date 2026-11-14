From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ketch: 0.18.1 -> 0.21.0
Date: Sat, 14 Nov 2026 11:04:19 +0000
Message-ID: <588080.patch.531a17183456@nixpkgs.nixlore.dev>
In-Reply-To: <588080@nixpkgs.nixlore.dev>
References: <588080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588080/commits/531a171834560b5e5f34b87c7e8a0e292070ec94
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/ketch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index e5d508cb6488..2bdec16ec62e 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ketch";
-  version = "0.18.1";
+  version = "0.21.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "1broseidon";
     repo = "ketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vXSYQJBZ0Eypy3S0qvJUEEk9SZnnIWmQ5DU3TGyuwfk=";
+    hash = "sha256-+jPPb9/BKhWm8ABecOOdF8k1Y6JC6LbYvRkHSn5tzWg=";
   };
 
-  vendorHash = "sha256-NqZlxCbXfH4OJQGEVQwA6uu5LLlKDmwGYDRM6V8U/+4=";
+  vendorHash = "sha256-ixmodeSZIWoJXLP2XvyktYpGgVEpeWLnSd4/kT+s+iw=";
 
   ldflags = [
     "-s"
