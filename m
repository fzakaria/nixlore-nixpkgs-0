From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-cloudwatch-agent: 1.300074.1 -> 1.300075.0
Date: Sat, 14 Nov 2026 09:05:04 +0000
Message-ID: <588029.patch.43a021efc1bb@nixpkgs.nixlore.dev>
In-Reply-To: <588029@nixpkgs.nixlore.dev>
References: <588029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588029/commits/43a021efc1bbc1428164bee369b0f9deed20ff87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-cloudwatch-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
index b7309178536e..f35066b09974 100644
--- a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
+++ b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "amazon-cloudwatch-agent";
-  version = "1.300074.1";
+  version = "1.300075.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-cloudwatch-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HVhs9Mx7yhhN5nDmy/wKNSlAAPk2Aha0vlwnaLADiaE=";
+    hash = "sha256-FM6qVYI4O1x9o7r2h2ErF7jDBX/vD66+jg4e9Frr/qw=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-3rzuZYi0meogvxBUa+U7ReZsNvMql8jVxAEv7DWSGRE=";
+  vendorHash = "sha256-5TjInO6NDYXwGo9t9Cwf+fthfsDlihJvO/AC7uHfE+U=";
 
   # See the list in https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300049.1/Makefile#L68-L77.
   subPackages = [
