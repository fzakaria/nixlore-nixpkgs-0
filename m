From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groovy: 5.0.4 -> 5.0.8
Date: Mon, 30 Mar 2026 01:34:14 +0000
Message-ID: <504856.patch.4fbf5f782e8a@nixpkgs.nixlore.dev>
In-Reply-To: <504856@nixpkgs.nixlore.dev>
References: <504856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504856/commits/4fbf5f782e8a4e6372c305b84e6a233c4a9845ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groovy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groovy/package.nix b/pkgs/by-name/gr/groovy/package.nix
index 453da0c52e72..f9396b3efd55 100644
--- a/pkgs/by-name/gr/groovy/package.nix
+++ b/pkgs/by-name/gr/groovy/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groovy";
-  version = "5.0.4";
+  version = "5.0.8";
 
   src = fetchurl {
     url = "mirror://apache/groovy/${finalAttrs.version}/distribution/apache-groovy-binary-${finalAttrs.version}.zip";
-    hash = "sha256-Xl6aRo1DRODI7gzWjGJ1HM9OX4+E162birxqAQFLn3k=";
+    hash = "sha256-O3VOK6IBvLjTFAGkA6iwqOQcl94QjrG0n8HitulrJSs=";
   };
 
   nativeBuildInputs = [
