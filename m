From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: 0.6.0 -> 0.6.1
Date: Sun, 04 Oct 2026 15:01:56 +0000
Message-ID: <570176.patch.980aaa762bf2@nixpkgs.nixlore.dev>
In-Reply-To: <570176@nixpkgs.nixlore.dev>
References: <570176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570176/commits/980aaa762bf235caf381f0cb6fa24559d16b4a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 872633225492..47c0264530b2 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "reader";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "mrusme";
     repo = "reader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R7U+atLrpx7ppdyMR381JUSOM7KAfDr8P9oEAzuZbCY=";
+    hash = "sha256-U9EXo3mAkeYVMOyEwIPWODqeg36lPj2ARNqW1yKayNI=";
   };
 
-  vendorHash = "sha256-XOcqyUGfE7tq1OY6h7WV33nBNgn+oLmKRSJfVKmXIz4=";
+  vendorHash = "sha256-xs8zNXTYhbj6Ilhmf1IRyQUwV95Em7qwV/V3+IXRxFI=";
 
   meta = {
     description = "Lightweight tool offering better readability of web pages on the CLI";
