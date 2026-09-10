From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snd: 26.6 -> 26.8
Date: Thu, 10 Sep 2026 01:20:33 +0000
Message-ID: <561777.patch.f3323ff0f7bf@nixpkgs.nixlore.dev>
In-Reply-To: <561777@nixpkgs.nixlore.dev>
References: <561777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561777/commits/f3323ff0f7bf1c9906f15fabddd277d644236c4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 7c570e94b9da..a931af01cb45 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snd";
-  version = "26.6";
+  version = "26.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/snd/snd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KTc3QGcrWWNlKmy4HSfiWq6wiu082xpyABITPeu3iEc=";
+    hash = "sha256-aOk4Dam1im2kikjmu5PWQ36qEp79PiE4Fvh6IxOohkc=";
   };
 
   nativeBuildInputs = [
