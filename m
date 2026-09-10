From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.102.3 -> 1.102.4
Date: Thu, 10 Sep 2026 22:54:59 +0000
Message-ID: <562013.patch.00880113b4c2@nixpkgs.nixlore.dev>
In-Reply-To: <562013@nixpkgs.nixlore.dev>
References: <562013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562013/commits/00880113b4c22cce86782e4ca59db5d1f3937ccb
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 pkgs/by-name/ta/tailscale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 79a40f7d8075..7382d9803d14 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale";
-  version = "1.102.3";
+  version = "1.102.4";
 
   outputs = [
     "out"
