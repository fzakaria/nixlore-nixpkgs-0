From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snis-unwrapped: 1.0.9 -> 1.1.1
Date: Tue, 01 Sep 2026 12:28:50 +0000
Message-ID: <558780.patch.0531d97b19c7@nixpkgs.nixlore.dev>
In-Reply-To: <558780@nixpkgs.nixlore.dev>
References: <558780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558780/commits/0531d97b19c7bfbae97d4c766d5eceb746e1c364
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index b2b7be915001..e92f139dfafe 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snis";
-  version = "1.0.9";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "smcameron";
     repo = "space-nerds-in-space";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H6ZeZOeKy8Z5HGicQs9CmjR2tDzD8AGvLr75Xx0YkAg=";
+    hash = "sha256-WRynZgJV++Jajt0vLUSGuJJ5A8IPxc7idp/g4W30Hy0=";
   };
 
   enableParallelBuilding = true;
