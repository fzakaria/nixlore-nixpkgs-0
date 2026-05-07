From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-vimlsp: 0.8.0-unstable-2023-06-26 -> 0-unstable-2023-06-26
Date: Thu, 07 May 2026 22:28:46 +0000
Message-ID: <517831.patch.537b3304ea58@nixpkgs.nixlore.dev>
In-Reply-To: <517831@nixpkgs.nixlore.dev>
References: <517831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517831/commits/537b3304ea5816c37138eaf94f326f67826fa659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-vimlsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-vimlsp/package.nix b/pkgs/by-name/co/coc-vimlsp/package.nix
index f08f17be1d96..533e6437e989 100644
--- a/pkgs/by-name/co/coc-vimlsp/package.nix
+++ b/pkgs/by-name/co/coc-vimlsp/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-vimlsp";
-  version = "0.8.0-unstable-2023-06-26";
+  version = "0-unstable-2023-06-26";
 
   src = fetchFromGitHub {
     owner = "iamcco";
