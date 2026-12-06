From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktunnel: 2.5.0 -> 2.6.0
Date: Sun, 06 Dec 2026 03:56:58 +0000
Message-ID: <598192.patch.46b2421dfef2@nixpkgs.nixlore.dev>
In-Reply-To: <598192@nixpkgs.nixlore.dev>
References: <598192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598192/commits/46b2421dfef2eef9bc2410b702ed93bde2b58af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktunnel/package.nix b/pkgs/by-name/kt/ktunnel/package.nix
index a405214b8ccd..bad8f3417897 100644
--- a/pkgs/by-name/kt/ktunnel/package.nix
+++ b/pkgs/by-name/kt/ktunnel/package.nix
@@ -5,7 +5,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "2.5.0";
+  version = "2.6.0";
 in
 buildGoModule {
   pname = "ktunnel";
@@ -15,7 +15,7 @@ buildGoModule {
     owner = "omrikiei";
     repo = "ktunnel";
     rev = "v${version}";
-    sha256 = "sha256-PFlst+i7ixNrs2dxKyEfCMEsslqcFl5ngy9EJrs9LqQ=";
+    sha256 = "sha256-IsAuA0xn3614PH5gJ4rAEKqlWw/oJemQCGqfS5o2MKc=";
   };
 
   ldflags = [
@@ -23,7 +23,7 @@ buildGoModule {
     "-w"
   ];
 
-  vendorHash = "sha256-9RT5NtsuhFGXHYoP9YFrNfQQlbeu1DB7gDkKgTn5z7g=";
+  vendorHash = "sha256-oGHBHvf8pHlo8UVG44Z94zwWr6v2ZUrHc29AjSdP4mg=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
