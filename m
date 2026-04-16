From: =?utf-8?q?Rumle_Nordstr=C3=B8m?= <madsrumlenordstrom@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] memos: 0.26.1 -> 0.26.2
Date: Thu, 16 Apr 2026 20:26:09 +0000
Message-ID: <510707.patch.dfd5c0bd50b0@nixpkgs.nixlore.dev>
In-Reply-To: <510707@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707/commits/dfd5c0bd50b0b5cccd3557c012d69217e514e216
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index 385d22206b1e..e5a15d2775c4 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -10,12 +10,12 @@
   pnpm,
 }:
 let
-  version = "0.26.1";
+  version = "0.26.2";
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "memos";
     rev = "v${version}";
-    hash = "sha256-DnUrrBB6f6Y77uiiGRc/lcPAGfP+qlNsN5KWIlB+lzY=";
+    hash = "sha256-TDsqxLgBJyTvxs1UHyv2FHUUx6eqzRBCJG+/sY0pNLg=";
   };
 
   memos-web = stdenvNoCC.mkDerivation (finalAttrs: {
@@ -49,7 +49,7 @@ buildGoModule {
   pname = "memos";
   inherit version src memos-web;
 
-  vendorHash = "sha256-bQA+3IRgcjlYHpPdJNl/rfWHk25xsclFW5kNM/zO4/Y=";
+  vendorHash = "sha256-ZUSl0PY9uMQK/NgZVGOxCVMDt6TEBmr84JsuJ2ndW6s=";
 
   preBuild = ''
     rm -rf server/router/frontend/dist
