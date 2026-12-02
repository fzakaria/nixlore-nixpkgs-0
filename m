From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcpd: 0-unstable-2026-11-17 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 05:22:09 +0000
Message-ID: <596431.patch.939fc4bdf9f2@nixpkgs.nixlore.dev>
In-Reply-To: <596431@nixpkgs.nixlore.dev>
References: <596431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596431/commits/939fc4bdf9f259c6f18ff0c5c5eb290f4fe8b764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
index 254b94138e81..427c44150401 100644
--- a/pkgs/by-name/od/odhcpd/package.nix
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odhcpd";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-30";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcpd.git";
-    rev = "4580970dabfb289de57fe5297c0be6f578bb30d2";
-    hash = "sha256-2T0Nnw84Dj37QK0NBsofcfYNzOeOcg5TUvZ2JxEP7RQ=";
+    rev = "d81c530cac648d4b35c6b63c902cc8f9f94cc90b";
+    hash = "sha256-JcKcnFGkTp7jDqafq6FBEpQqjyt+ZSsfJl6i9pFEgWY=";
   };
 
   nativeBuildInputs = [ cmake ];
