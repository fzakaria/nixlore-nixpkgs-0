From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xhosts: Fix invalid unstable version scheme
Date: Thu, 20 Aug 2026 23:04:44 +0000
Message-ID: <554852.patch.2ed0c971f831@nixpkgs.nixlore.dev>
In-Reply-To: <554852@nixpkgs.nixlore.dev>
References: <554852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554852/commits/2ed0c971f831454871c60dfdef05ba188e33c121
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/xh/xhosts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xh/xhosts/package.nix b/pkgs/by-name/xh/xhosts/package.nix
index 9d09471ff241..ad4999bf8ec3 100644
--- a/pkgs/by-name/xh/xhosts/package.nix
+++ b/pkgs/by-name/xh/xhosts/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "nss-xhosts";
-  version = "unstable-2023-12-30";
+  version = "0-unstable-2023-12-30";
 
   src = fetchFromGitHub {
     owner = "dvob";
