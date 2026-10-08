From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: 5.2.6 -> 5.5.1
Date: Thu, 08 Oct 2026 22:29:55 +0000
Message-ID: <571902.patch.7824cdb51f5d@nixpkgs.nixlore.dev>
In-Reply-To: <571902@nixpkgs.nixlore.dev>
References: <571902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571902/commits/7824cdb51f5d5d8f368cd7cafec9f1bc1f7c857d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index 1400c1fbf614..b2c30903fb22 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpoller";
-  version = "5.2.6";
+  version = "5.5.1";
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K7V+YT97r+Rgya/eBcJl7phgPyZYJIltxuxiFYDtCkM=";
+    hash = "sha256-2MYNMSaTuR0PZY8hMB1RLgwTjZHdCbgo/vLSQuN7ehQ=";
   };
 
-  vendorHash = "sha256-3geIlYnuolVpYbCuWH6/22nMCHNNBZMMw0DDlTj8vNA=";
+  vendorHash = "sha256-Aa5+DwYVFPaYA6CehG2ffy2wCbZCWduLR11joA6d7KE=";
 
   ldflags = [
     "-w"
