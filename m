From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpak: 2.14.18 -> 2.14.20
Date: Sat, 05 Dec 2026 12:06:06 +0000
Message-ID: <597906.patch.94741a829f0e@nixpkgs.nixlore.dev>
In-Reply-To: <597906@nixpkgs.nixlore.dev>
References: <597906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597906/commits/94741a829f0ee6f349b7d79ae7ce68de1b462cc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpak/package.nix b/pkgs/by-name/cp/cpak/package.nix
index 62b44e0f0202..577f796f237e 100644
--- a/pkgs/by-name/cp/cpak/package.nix
+++ b/pkgs/by-name/cp/cpak/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cpak";
-  version = "2.14.18";
+  version = "2.14.20";
 
   src = fetchFromGitHub {
     owner = "Containerpak";
     repo = "cpak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3KLgLAz75NByEWmUCeOHoUxpYFnrBFQL+xPYzSWqL8=";
+    hash = "sha256-ivVN6ccA/52cmA0IjsdQQxSAH4vE7MVVv5yzfv8lTOw=";
   };
 
-  vendorHash = "sha256-32I5R+ZSnEVyvwSeoKZDP1tstvAESRd6jrLkbe6Qvgo=";
+  vendorHash = "sha256-lxRSKn7Edlw/lyHDJhkSMdSZsUxqwXIW8jwa/CIqWgM=";
 
   subPackages = [
     "."
