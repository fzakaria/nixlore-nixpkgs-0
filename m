From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydrogen: 1.2.6 -> 1.2.7
Date: Fri, 02 Oct 2026 20:32:56 +0000
Message-ID: <569571.patch.925f2b6991af@nixpkgs.nixlore.dev>
In-Reply-To: <569571@nixpkgs.nixlore.dev>
References: <569571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569571/commits/925f2b6991afd0cc9d10f8942b9f6fb60dcf1d42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrogen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydrogen/package.nix b/pkgs/by-name/hy/hydrogen/package.nix
index c51d87be431b..26b33cbe1d4c 100644
--- a/pkgs/by-name/hy/hydrogen/package.nix
+++ b/pkgs/by-name/hy/hydrogen/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydrogen";
-  version = "1.2.6";
+  version = "1.2.7";
 
   src = fetchFromGitHub {
     owner = "hydrogen-music";
     repo = "hydrogen";
     tag = finalAttrs.version;
-    hash = "sha256-JK4AAGMby2S2fh9bmgb2mSHBgKfUQ481GDjAvOdSnjs=";
+    hash = "sha256-q+awJeq0wtZDPTLSsvWxxEGwlXo4+AY/fDLoJHff79w=";
   };
 
   nativeBuildInputs = [
