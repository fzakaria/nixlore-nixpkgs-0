From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h5utils: 1.13.2 -> 1.13.3
Date: Sat, 05 Sep 2026 07:48:48 +0000
Message-ID: <560132.patch.7ac000edc64a@nixpkgs.nixlore.dev>
In-Reply-To: <560132@nixpkgs.nixlore.dev>
References: <560132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560132/commits/7ac000edc64ab2361969c9fba9f912d8728a8381
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h5/h5utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/h5/h5utils/package.nix b/pkgs/by-name/h5/h5utils/package.nix
index 8997c406099b..d48dc3ed690b 100644
--- a/pkgs/by-name/h5/h5utils/package.nix
+++ b/pkgs/by-name/h5/h5utils/package.nix
@@ -10,14 +10,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.13.2";
+  version = "1.13.3";
   pname = "h5utils";
 
   # fetchurl is used instead of fetchFromGitHub because the git repo version requires
   # additional tools to build compared to the tarball release; see the README for details.
   src = fetchurl {
     url = "https://github.com/stevengj/h5utils/releases/download/${finalAttrs.version}/h5utils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7qeFWoI1+st8RU5hEDCY5VZY2g3fS23luCqZLl8CQ1E=";
+    hash = "sha256-rpay8sbReCrlF3Pv1b7UfDzK3HTvRxsaJfkbHZDVOe4=";
   };
 
   # libdf is an alternative name for libhdf (hdf4)
