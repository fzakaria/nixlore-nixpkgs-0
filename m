From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktunnel: 2.0.2 -> 2.5.0
Date: Fri, 13 Nov 2026 09:34:48 +0000
Message-ID: <587578.patch.6909778dba00@nixpkgs.nixlore.dev>
In-Reply-To: <587578@nixpkgs.nixlore.dev>
References: <587578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587578/commits/6909778dba006607501deb1592400cd90087165b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktunnel/package.nix b/pkgs/by-name/kt/ktunnel/package.nix
index 3f8c04b22f24..a405214b8ccd 100644
--- a/pkgs/by-name/kt/ktunnel/package.nix
+++ b/pkgs/by-name/kt/ktunnel/package.nix
@@ -5,7 +5,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "2.0.2";
+  version = "2.5.0";
 in
 buildGoModule {
   pname = "ktunnel";
@@ -15,7 +15,7 @@ buildGoModule {
     owner = "omrikiei";
     repo = "ktunnel";
     rev = "v${version}";
-    sha256 = "sha256-SJ6WCLJLKVODVsvPQUngV0oz60dpFT1mRDLNaeJ6P7M=";
+    sha256 = "sha256-PFlst+i7ixNrs2dxKyEfCMEsslqcFl5ngy9EJrs9LqQ=";
   };
 
   ldflags = [
