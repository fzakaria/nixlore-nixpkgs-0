From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.11.0 -> 2.11.1
Date: Sun, 31 May 2026 17:04:28 +0000
Message-ID: <526421.patch.8b0e5474619e@nixpkgs.nixlore.dev>
In-Reply-To: <526421@nixpkgs.nixlore.dev>
References: <526421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526421/commits/8b0e5474619eeb4e0b3db738b20638d1862df454
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgpt/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index d910398fa553..2bdbd8481e44 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tgpt";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mEzTvurjG/58qgNtJie7Iy6rSkiu2VbDIu1MiyrcEyo=";
+    hash = "sha256-FsLJXJBPg9Lz5iOcoIMkcs8zH4hkSWKjlIU0MLjL4k0=";
   };
 
-  vendorHash = "sha256-Xilu4wzDkwf15LmVH0Pkk91/nDisUu66aPP0JvT4ldo=";
+  vendorHash = "sha256-MV86fp6684lBhFrqYXJCf1OguftncVVb/1wEPgvaOYc=";
 
   buildInputs = [ libx11 ];
 
@@ -28,7 +28,6 @@ buildGoModule (finalAttrs: {
   preCheck = ''
     # Remove test which need network access
     rm src/providers/koboldai/koboldai_test.go
-    rm src/providers/phind/phind_test.go
   '';
 
   meta = {
