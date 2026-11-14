From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap-formatter: 3.1.4 -> 3.1.5
Date: Sat, 14 Nov 2026 14:16:26 +0000
Message-ID: <588190.patch.3856e3500d85@nixpkgs.nixlore.dev>
In-Reply-To: <588190@nixpkgs.nixlore.dev>
References: <588190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588190/commits/3856e3500d8547543d9b2979a7ff12d07315f631
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap-formatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nm/nmap-formatter/package.nix b/pkgs/by-name/nm/nmap-formatter/package.nix
index 0d686deb78bd..91f019d02a91 100644
--- a/pkgs/by-name/nm/nmap-formatter/package.nix
+++ b/pkgs/by-name/nm/nmap-formatter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nmap-formatter";
-  version = "3.1.4";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "vdjagilev";
     repo = "nmap-formatter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GpJ6zEyGSYEXSPjZ0vTdSodQw4HvytPM0FcYfkvX81M=";
+    hash = "sha256-xsHlvafdgrWaMbINhcmo+mHFhO7iFlAG7ovBWlrOy9Q=";
   };
 
-  vendorHash = "sha256-0CTtw3QXnKBeHNFdkSfQhs+TSY5nrpLi36fS3Sz6A08=";
+  vendorHash = "sha256-J43xWjQ7vXsj9qyI/6EJI0/70NDnjpnVauN/nt3IXVQ=";
 
   meta = {
     description = "Tool that allows you to convert nmap output";
