From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snd: 26.6 -> 26.8
Date: Fri, 04 Dec 2026 20:27:13 +0000
Message-ID: <597635.patch.9b976296dc66@nixpkgs.nixlore.dev>
In-Reply-To: <597635@nixpkgs.nixlore.dev>
References: <597635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597635/commits/9b976296dc66062dd03033d4deab98cd8c9986de
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 1cba97fe5fa6..68536b593d3a 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snd";
-  version = "26.6";
+  version = "26.8";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/snd/snd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KTc3QGcrWWNlKmy4HSfiWq6wiu082xpyABITPeu3iEc=";
+    hash = "sha256-aOk4Dam1im2kikjmu5PWQ36qEp79PiE4Fvh6IxOohkc=";
   };
 
   patches = [
