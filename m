From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinit: 3.17.0 -> 3.17.1
Date: Mon, 12 Oct 2026 11:56:17 +0000
Message-ID: <573167.patch.a9b6d8e55e05@nixpkgs.nixlore.dev>
In-Reply-To: <573167@nixpkgs.nixlore.dev>
References: <573167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573167/commits/a9b6d8e55e05f08ad52d6a265827b3800e747d02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b28ace83030c6d8c1812a105597448561b3d54e)
---
 pkgs/by-name/zi/zinit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
index 644a83527456..4ca90c3b1732 100644
--- a/pkgs/by-name/zi/zinit/package.nix
+++ b/pkgs/by-name/zi/zinit/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zinit";
-  version = "3.17.0";
+  version = "3.17.1";
 
   src = fetchFromGitHub {
     owner = "zdharma-continuum";
     repo = "zinit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5QURQfU0J1zrnJFVlFYM3WNRbQPd5iWTX6MGxManDOs=";
+    hash = "sha256-oHhcsPDYoDppuOVc1zFWbBywRVXUkAbbhWDA8+c9FNs=";
   };
 
   outputs = [
