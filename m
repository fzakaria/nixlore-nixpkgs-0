From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glabels-qt: fix invalid unstable version scheme
Date: Sat, 22 Aug 2026 10:58:52 +0000
Message-ID: <555360.patch.0e6243a10479@nixpkgs.nixlore.dev>
In-Reply-To: <555360@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360/commits/0e6243a104793aee69a5de0e4123bce33c9cf406
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/gl/glabels-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index da8c47a5c03c..840d944e913b 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "glabels-qt";
-  version = "unstable-2025-12-03";
+  version = "3.99-unstable-2025-12-03";
 
   src = fetchFromGitHub {
     owner = "j-evins";
