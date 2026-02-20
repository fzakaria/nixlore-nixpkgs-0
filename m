From: "Jack Hickey" <jhickey@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bento: 1.14.1 -> 1.15.0
Date: Fri, 20 Feb 2026 15:39:00 +0000
Message-ID: <492501.patch.df3934577d0c@nixpkgs.nixlore.dev>
In-Reply-To: <492501@nixpkgs.nixlore.dev>
References: <492501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492501/commits/df3934577d0cdaa755a8866c4c7f8a094b684931
X-GitHub-Login: jackbhickey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   https://github.com/warpstreamlabs/bento/releases/tag/v1.15.0
---
 pkgs/by-name/be/bento/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
index ff01e844f53b..454e5242fa69 100644
--- a/pkgs/by-name/be/bento/package.nix
+++ b/pkgs/by-name/be/bento/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "bento";
-  version = "1.14.1";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "warpstreamlabs";
     repo = "bento";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hnDWnN07sf8ymSbwrVIQJrgiEKr81osswcGi8emSGac=";
+    hash = "sha256-XFp10TcDDbFe6A5QVvvd2YJqdBe96RmJ/WQIt2SITtg=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-pCfDRnCoEjeuFuLthk6zQ1Gh4Cb+Ix9J+lh1sqA1Bf8=";
+  vendorHash = "sha256-TVsRjN/BDLN+8Qt2m70vrd5rx5wE+yUesiUB8i3vPmc=";
 
   subPackages = [
     "cmd/bento"
