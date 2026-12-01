From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clj-kondo: 2026.10.26 -> 2026.12.01
Date: Tue, 01 Dec 2026 23:40:37 +0000
Message-ID: <596340.patch.9ef872e71bd3@nixpkgs.nixlore.dev>
In-Reply-To: <596340@nixpkgs.nixlore.dev>
References: <596340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596340/commits/9ef872e71bd3f15205f9d62afc260cac1ec1aa5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clj-kondo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clj-kondo/package.nix b/pkgs/by-name/cl/clj-kondo/package.nix
index 4cd0be80e3b7..021b4ec814b7 100644
--- a/pkgs/by-name/cl/clj-kondo/package.nix
+++ b/pkgs/by-name/cl/clj-kondo/package.nix
@@ -7,11 +7,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "clj-kondo";
-  version = "2026.10.26";
+  version = "2026.12.01";
 
   src = fetchurl {
     url = "https://github.com/clj-kondo/clj-kondo/releases/download/v${finalAttrs.version}/clj-kondo-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-KC6xS0cFL3Iw+jLdJfpLQAZRAbnoeVT0IY+FUPAMpmc=";
+    sha256 = "sha256-lR9WYRsYU2Hsm03Mi8GTiPYiBbsBLe7eFz2cXQipylo=";
   };
 
   extraNativeImageBuildArgs = [
