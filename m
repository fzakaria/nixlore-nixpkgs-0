From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zennotes-desktop: 2.58.0 -> 2.59.0
Date: Wed, 23 Sep 2026 21:18:16 +0000
Message-ID: <566322.patch.21b6168d7386@nixpkgs.nixlore.dev>
In-Reply-To: <566322@nixpkgs.nixlore.dev>
References: <566322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566322/commits/21b6168d7386465207a65ab8e25d3b30ecfa1715
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 247b420e2264..8ebe4d7609b1 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.58.0";
-  npmDepsHash = "sha256-Td/d4ntAJn7HnzeoamALWWLFw6J6SQsXPnRJHtT+Ap0=";
+  version = "2.59.0";
+  npmDepsHash = "sha256-82dOzV5mveAbdYmHIpxrSkwu/XMUk4gzyhqkpL5vlvQ=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8okSuj/JO7zt2N99mZolQFav8TXCSB9jLUzxCbohy7U=";
+    hash = "sha256-uCPoHxQ37OqQ12UkJdh7NvMm110CEd2OnGhrf/wdcww=";
   };
 
   npmWorkspace = "apps/desktop";
