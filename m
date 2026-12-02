From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.12 -> 24.13
Date: Wed, 02 Dec 2026 10:19:56 +0000
Message-ID: <596541.patch.1ba12a920f8e@nixpkgs.nixlore.dev>
In-Reply-To: <596541@nixpkgs.nixlore.dev>
References: <596541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596541/commits/1ba12a920f8e1036510ca0727804a004c4d94b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 3bad5b55c1cf..b54fe24572bc 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -39,7 +39,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-NeizAXpAnLp2eemCZJlKBSUiqHKbZtgT0qudN7isg4k=";
+      x86_64-linux = "sha256-u/gNQEI+lmpKVsyVW/0ZYyvJPs+pmWF4DjohwTl/FdY=";
     }
     .${system} or throwSystem;
 
@@ -48,7 +48,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.12";
+  version = "24.13";
 
   src = fetchzip {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
