From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvemap: 0.0.7 -> 1.0.0
Date: Mon, 28 Jul 2025 00:47:48 +0000
Message-ID: <428957.patch.fa04a086d25c@nixpkgs.nixlore.dev>
In-Reply-To: <428957@nixpkgs.nixlore.dev>
References: <428957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428957/commits/fa04a086d25c09a7f6ed11b732d163ba55ef9152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvemap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cv/cvemap/package.nix b/pkgs/by-name/cv/cvemap/package.nix
index df210bc5c701..d3fd1cb52541 100644
--- a/pkgs/by-name/cv/cvemap/package.nix
+++ b/pkgs/by-name/cv/cvemap/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "cvemap";
-  version = "0.0.7";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "cvemap";
     tag = "v${version}";
-    hash = "sha256-Ste08J3KIJmugKZegU82wq6N+B5DaHc8Z0UtqKsUYE8=";
+    hash = "sha256-pzCLzSsAaoiRrTBENnmyqaSyDnHQdDAcTNyaxpc7mt4=";
   };
 
-  vendorHash = "sha256-+gYJkKJLUsCbh0JhVNOdr8U5pgWYjD56KZ0VePoYecU=";
+  vendorHash = "sha256-4GW1mgwOXbdiDmQoN1yxVOJC8mXpqkKliabWZzvOff4=";
 
   subPackages = [
     "cmd/cvemap/"
