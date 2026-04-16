From: "Stefan Mayrhofer" <stefan.mayrhofer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: 3.2.0 -> 3.2.2
Date: Thu, 16 Apr 2026 19:04:24 +0000
Message-ID: <510687.patch.00bd1dc163c3@nixpkgs.nixlore.dev>
In-Reply-To: <510687@nixpkgs.nixlore.dev>
References: <510687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510687/commits/00bd1dc163c37836d0a6c1ab6977c422da5579f5
X-GitHub-Login: Stefichen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 570c8693a478..73fd6adc70c4 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -21,7 +21,7 @@
 
 buildNpmPackage rec {
   pname = "bruno";
-  version = "3.2.0";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "usebruno";
