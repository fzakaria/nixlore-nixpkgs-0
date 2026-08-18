From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makedepend: 1.0.9 -> 1.0.10
Date: Tue, 18 Aug 2026 11:05:25 +0000
Message-ID: <553878.patch.424ec9efff03@nixpkgs.nixlore.dev>
In-Reply-To: <553878@nixpkgs.nixlore.dev>
References: <553878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553878/commits/424ec9efff03e22d13972e8c1f4dde2376d85dd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makedepend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/makedepend/package.nix b/pkgs/by-name/ma/makedepend/package.nix
index 05783f7f36b8..54157829b504 100644
--- a/pkgs/by-name/ma/makedepend/package.nix
+++ b/pkgs/by-name/ma/makedepend/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "makedepend";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchurl {
     url = "mirror://xorg/individual/util/makedepend-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ktDetln/9tjdvB0n/EyozrK22+Fdc/CgTtwJ8cV4LdQ=";
+    hash = "sha256-8njEaGKF1wKSwD9zOcw8CoEfxsS/nAU5BtClcy6skTg=";
   };
 
   strictDeps = true;
