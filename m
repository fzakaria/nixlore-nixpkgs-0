From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odhcpd: 0-unstable-2026-11-17 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 09:49:01 +0000
Message-ID: <596525.patch.84d3fa058768@nixpkgs.nixlore.dev>
In-Reply-To: <596525@nixpkgs.nixlore.dev>
References: <596525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596525/commits/84d3fa0587680470d8d73571987f187c2c169b52
X-GitHub-Login: savyajha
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
