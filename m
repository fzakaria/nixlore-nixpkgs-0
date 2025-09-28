From: "Leo Newton" <leo.newton@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to Latest Version. 1.88.3
Date: Sun, 28 Sep 2025 00:20:51 +0000
Message-ID: <446795.patch.1e01d4e7a746@nixpkgs.nixlore.dev>
In-Reply-To: <446795@nixpkgs.nixlore.dev>
References: <446795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446795/commits/1e01d4e7a74670e2427bd435b6aa6493cd93339c
X-GitHub-Login: leonewt0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index c3891e1badff..faf4eee17d94 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale";
-  version = "1.86.5";
+  version = "1.88.3";
 
   outputs = [
     "out"
