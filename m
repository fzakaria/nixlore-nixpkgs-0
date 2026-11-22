From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.10 -> 24.12
Date: Sun, 22 Nov 2026 09:10:30 +0000
Message-ID: <591654.patch.270f8fad5b40@nixpkgs.nixlore.dev>
In-Reply-To: <591654@nixpkgs.nixlore.dev>
References: <591654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591654/commits/270f8fad5b40246d635b591fa59e86deca48bdf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 113e9c72d89d..3bad5b55c1cf 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -39,7 +39,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-O/8hNUqUrg3Th0ofbD8r/3FNEOfTAAt5THtltey6DAk=";
+      x86_64-linux = "sha256-NeizAXpAnLp2eemCZJlKBSUiqHKbZtgT0qudN7isg4k=";
     }
     .${system} or throwSystem;
 
@@ -48,7 +48,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.10";
+  version = "24.12";
 
   src = fetchzip {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
