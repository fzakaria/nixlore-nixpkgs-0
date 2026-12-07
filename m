From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/38] dcpomatic: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:13 +0000
Message-ID: <598990.patch.5d7b8fb8e689@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/5d7b8fb8e689500fd151b6abe62f16edc421c948
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225813.ByX7cmrCdVwdOkE5S2yj-XVnp1sLk1JD-UR5tPSO4Ro@z>

---
 pkgs/by-name/dc/dcpomatic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index 06f9bfe249c6..db54f97f9737 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -26,7 +26,7 @@
   xercesc,
   ffmpeg-headless,
   fmt,
-  nettle,
+  nettle_4,
   libjpeg,
   sqlite,
   wxwidgets_3_2,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-headless
     fmt
     libsub
-    nettle
+    nettle_4
     libjpeg
     sqlite
     wxwidgets_3_2
