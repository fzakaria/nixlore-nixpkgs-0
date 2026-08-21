From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafetch: Fix invalid unstable version scheme
Date: Fri, 21 Aug 2026 21:31:09 +0000
Message-ID: <555203.patch.f40e7b08d3e1@nixpkgs.nixlore.dev>
In-Reply-To: <555203@nixpkgs.nixlore.dev>
References: <555203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555203/commits/f40e7b08d3e13d1fea189af72f1e3eb7f1f095d4
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ya/yafetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yafetch/package.nix b/pkgs/by-name/ya/yafetch/package.nix
index 5515650b8f0c..ce87c0a733e8 100644
--- a/pkgs/by-name/ya/yafetch/package.nix
+++ b/pkgs/by-name/ya/yafetch/package.nix
@@ -6,7 +6,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "yafetch";
-  version = "unstable-2022-04-20";
+  version = "0-unstable-2022-04-20";
 
   src = fetchFromGitHub {
     owner = "kira64xyz";
