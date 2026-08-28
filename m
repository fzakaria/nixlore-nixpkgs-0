From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktunnel: 1.6.1 -> 2.0.2
Date: Fri, 28 Aug 2026 20:03:51 +0000
Message-ID: <557491.patch.ef3ad9e88dd4@nixpkgs.nixlore.dev>
In-Reply-To: <557491@nixpkgs.nixlore.dev>
References: <557491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557491/commits/ef3ad9e88dd4cdb4956a40cce28a4b16a91ecc45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kt/ktunnel/package.nix b/pkgs/by-name/kt/ktunnel/package.nix
index 4135d62437a0..1edd3646c04a 100644
--- a/pkgs/by-name/kt/ktunnel/package.nix
+++ b/pkgs/by-name/kt/ktunnel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "1.6.1";
+  version = "2.0.2";
 in
 buildGoModule {
   pname = "ktunnel";
@@ -14,7 +14,7 @@ buildGoModule {
     owner = "omrikiei";
     repo = "ktunnel";
     rev = "v${version}";
-    sha256 = "sha256-rcUCIUIyBCSuMly7y0GUNQCdJUgsj7Oi6Hpz23uXoJw=";
+    sha256 = "sha256-SJ6WCLJLKVODVsvPQUngV0oz60dpFT1mRDLNaeJ6P7M=";
   };
 
   ldflags = [
@@ -22,7 +22,7 @@ buildGoModule {
     "-w"
   ];
 
-  vendorHash = "sha256-Q8t/NWGeUB1IpxdsxvyvbYh/adtcA4p+7bcCy9YFjsw=";
+  vendorHash = "sha256-9RT5NtsuhFGXHYoP9YFrNfQQlbeu1DB7gDkKgTn5z7g=";
 
   preCheck = "export HOME=$(mktemp -d)";
 
