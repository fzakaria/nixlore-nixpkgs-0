From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-vimlsp: 0-unstable-2023-06-26 -> 0.8.0-unstable-2023-06-26
Date: Fri, 07 Nov 2025 13:53:24 +0000
Message-ID: <459460.patch.d0b482bc1755@nixpkgs.nixlore.dev>
In-Reply-To: <459460@nixpkgs.nixlore.dev>
References: <459460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459460/commits/d0b482bc1755ffe5131c92111caaf61bbfa8f00c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-vimlsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-vimlsp/package.nix b/pkgs/by-name/co/coc-vimlsp/package.nix
index 06ac152b85e4..7090854bc472 100644
--- a/pkgs/by-name/co/coc-vimlsp/package.nix
+++ b/pkgs/by-name/co/coc-vimlsp/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-vimlsp";
-  version = "0-unstable-2023-06-26";
+  version = "0.8.0-unstable-2023-06-26";
 
   src = fetchFromGitHub {
     owner = "iamcco";
