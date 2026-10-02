From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-z: 2.0.0 -> 2.0.1
Date: Fri, 02 Oct 2026 05:22:31 +0000
Message-ID: <569301.patch.f96e68f3b8a3@nixpkgs.nixlore.dev>
In-Reply-To: <569301@nixpkgs.nixlore.dev>
References: <569301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569301/commits/f96e68f3b8a3fc53e3e0281e2e3be96340b81d05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-z/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-z/package.nix b/pkgs/by-name/zs/zsh-z/package.nix
index de418f0f4fa9..5f6a657341e7 100644
--- a/pkgs/by-name/zs/zsh-z/package.nix
+++ b/pkgs/by-name/zs/zsh-z/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-z";
-  version = "2.0.0";
+  version = "2.0.1";
 
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "agkozak";
     repo = "zsh-z";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r12crTTTYRYztuTCz7/59d4ig/O1x+I7lvf4r+b2fFM=";
+    hash = "sha256-3dDvvDoXfSZlFv0L5wQZW/v/3FdVS9U5gT/r9DfUvjk=";
   };
 
   strictDeps = true;
