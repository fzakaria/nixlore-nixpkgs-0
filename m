From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowitness: 3.0.5 -> 3.1.0
Date: Mon, 17 Nov 2025 20:18:16 +0000
Message-ID: <462687.patch.af1ceb8ac101@nixpkgs.nixlore.dev>
In-Reply-To: <462687@nixpkgs.nixlore.dev>
References: <462687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462687/commits/af1ceb8ac10126f22e6a6b07a1899f873ae726c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowitness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gowitness/package.nix b/pkgs/by-name/go/gowitness/package.nix
index c4381a920f40..9db32d66730a 100644
--- a/pkgs/by-name/go/gowitness/package.nix
+++ b/pkgs/by-name/go/gowitness/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "gowitness";
-  version = "3.0.5";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "sensepost";
     repo = "gowitness";
     tag = version;
-    hash = "sha256-oEEq4f5G0kOpaj4KORbVhZqW4RPkBXC33PXYUHhoMxo=";
+    hash = "sha256-i7yaen7Ht34D6Ryt5C/oFnBVx9M2uQEJGA1t1OCpcyo=";
   };
 
-  vendorHash = "sha256-2hG+93LzJ+kUVCOXFGk83Asvn7zLWq2BSqrq+eOJhQ0=";
+  vendorHash = "sha256-IvOmBCJ07ASKpxgk6+FLNg4wJi6E0Lh38f+DAnR0gDg=";
 
   ldflags = [
     "-s"
