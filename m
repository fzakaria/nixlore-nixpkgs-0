From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-desktop-portal-umbriel: 0-unstable-2026-12-01 -> 0-unstable-2026-12-06
Date: Mon, 07 Dec 2026 20:58:39 +0000
Message-ID: <598928.patch.d80327b7538d@nixpkgs.nixlore.dev>
In-Reply-To: <598928@nixpkgs.nixlore.dev>
References: <598928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598928/commits/d80327b7538d527a31499e871ccb336320786b9b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index d1d6401d407f..eaee11579cdf 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation {
   pname = "xdg-desktop-portal-umbriel";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-06";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,8 +40,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "xdg-desktop-portal-umbriel";
     # No tagged releases yet
-    rev = "f3803323d16fb61b64784444e7c97047c50cd718";
-    hash = "sha256-gizUcoVrTjY6rUauXpWc6PecS1LgZ/eOv2N1OWsOLkQ=";
+    rev = "62bb04560bd8a073049259c130533ac8d3126607";
+    hash = "sha256-sQZr6xZa+NdxJfNYOTesTMFHvRc9jOhpgCb3Ks0GfpE=";
   };
 
   nativeBuildInputs = [
