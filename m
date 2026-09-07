From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.15 -> 26.0.99.904
Date: Mon, 07 Sep 2026 07:16:46 +0000
Message-ID: <560791.patch.3497ab3cbe02@nixpkgs.nixlore.dev>
In-Reply-To: <560791@nixpkgs.nixlore.dev>
References: <560791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560791/commits/3497ab3cbe022f9937ede0491ae0a618e4c50e60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index e308db447108..f4aa092c3899 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -56,11 +56,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwayland";
-  version = "24.1.15";
+  version = "26.0.99.904";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xwayland-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cxG0vNoiz8GcuZaA6xw1z8HqiFmBMQY58EKf4pSMEi4=";
+    hash = "sha256-QFflQodDd7vXoHAyFSIVKCcQJ4N4K1shAKEcQug60Jw=";
   };
 
   postPatch = ''
