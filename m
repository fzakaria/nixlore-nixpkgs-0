From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-root-cmds: 0.15.0-unstable-2026-02-12 -> 0.16.0
Date: Tue, 24 Mar 2026 22:57:13 +0000
Message-ID: <503189.patch.19366bfab014@nixpkgs.nixlore.dev>
In-Reply-To: <503189@nixpkgs.nixlore.dev>
References: <503189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503189/commits/19366bfab0140b334981f51613eee8200cba65b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-root/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 88558bc4834c..99c9b580f699 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "u-root";
-  version = "0.15.0-unstable-2026-02-12";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "u-root";
