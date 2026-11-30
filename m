From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erigon: 3.8.1 -> 3.8.2
Date: Mon, 30 Nov 2026 15:59:29 +0000
Message-ID: <595636.patch.259f1b623b92@nixpkgs.nixlore.dev>
In-Reply-To: <595636@nixpkgs.nixlore.dev>
References: <595636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595636/commits/259f1b623b92a90ec2c4d48bdeef2c6beebd75df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erigon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index 47d70c55520d..874f376872ac 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "erigon";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "erigontech";
     repo = "erigon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cA2pNeHgcdezweJRKK7zJEWg/IkJrGi+3NarDajFZFw=";
+    hash = "sha256-Qds2aWJFucvrwNJeUXa15WUN9GM9geNMNFHbyYXpPHk=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-nZnUz7uP83XZ9d2yTQ2TTC9XEbpSZC9UBucUMHBVnPk=";
+  vendorHash = "sha256-JbltIwRC0/Yjp08qW2JylFYN3jdvDlIS3d6ET4i3Bnw=";
   proxyVendor = true;
 
   subPackages = [
