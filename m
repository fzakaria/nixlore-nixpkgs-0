From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sif: 0-unstable-2026-10-09 -> 0-unstable-2026-11-07
Date: Tue, 10 Nov 2026 21:52:21 +0000
Message-ID: <586425.patch.a02c72988542@nixpkgs.nixlore.dev>
In-Reply-To: <586425@nixpkgs.nixlore.dev>
References: <586425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586425/commits/a02c72988542a7c7b97497c590d93a0a91aaeb7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sif/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sif/package.nix b/pkgs/by-name/si/sif/package.nix
index bf01fe0aca75..41dd50f18304 100644
--- a/pkgs/by-name/si/sif/package.nix
+++ b/pkgs/by-name/si/sif/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sif";
-  version = "0-unstable-2026-10-09";
+  version = "0-unstable-2026-11-07";
 
   src = fetchFromGitHub {
     owner = "vmfunc";
     repo = "sif";
-    rev = "f98638f11dfbb76ea8f98e430c5580142504c0ee";
-    hash = "sha256-q1ws79Fe0Vzp/vt7kPE2hrtTKPr8PUDOXUQTm04gsxA=";
+    rev = "5ed3a4c4719f6cd7aea5eef9339e557c90670103";
+    hash = "sha256-ZNoQ3sj77cfSHSYNKYnN/N1LdocDNFeh/i5szeOCn1I=";
   };
 
-  vendorHash = "sha256-3TF9LNTDAjm81w7AMo0YZXN3FInFNw5T0ZMXGjk2cTQ=";
+  vendorHash = "sha256-MRxcKDkyjXr7VsxWQVxSJfd+MyUlsTSAalmb2AaLIbY=";
 
   subPackages = [ "cmd/sif" ];
 
