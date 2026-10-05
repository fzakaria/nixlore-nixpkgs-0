From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatfiles: 1.0 -> 2.0
Date: Mon, 05 Oct 2026 16:09:12 +0000
Message-ID: <570560.patch.52a2f5a4cbda@nixpkgs.nixlore.dev>
In-Reply-To: <570560@nixpkgs.nixlore.dev>
References: <570560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570560/commits/52a2f5a4cbdab5e59692a4a8622cde9162d0691a
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatfiles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatfiles/package.nix b/pkgs/by-name/wh/whatfiles/package.nix
index cf852e6bfbee..8cfcb7f8bd9d 100644
--- a/pkgs/by-name/wh/whatfiles/package.nix
+++ b/pkgs/by-name/wh/whatfiles/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatfiles";
-  version = "1.0";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "spieglt";
     repo = "whatfiles";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5Ju9g7/B9uxLkQzV/MN3vBkjve4EAMseO6K4HTAoS/o=";
+    hash = "sha256-MtYoKY33HjjxN+z4w5pKJ4n0v4xVygR/aLTd+qygODo=";
   };
 
   installPhase = ''
