From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zennotes-desktop: 2.59.0 -> 2.60.0
Date: Wed, 23 Sep 2026 21:18:17 +0000
Message-ID: <566322.patch.a7d2958c7b44@nixpkgs.nixlore.dev>
In-Reply-To: <566322@nixpkgs.nixlore.dev>
References: <566322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566322/commits/a7d2958c7b44720b4c883e9292d696ee5aee6fb8
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 8ebe4d7609b1..a297ae307c35 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.59.0";
-  npmDepsHash = "sha256-82dOzV5mveAbdYmHIpxrSkwu/XMUk4gzyhqkpL5vlvQ=";
+  version = "2.60.0";
+  npmDepsHash = "sha256-0YYKr1Y84j/i8ohbqoOdwNKmeuyH+vtBZC4LmVE8DGA=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uCPoHxQ37OqQ12UkJdh7NvMm110CEd2OnGhrf/wdcww=";
+    hash = "sha256-CZcxReXEywlj7yL7vyIyozeu1eCIcHZtjYk74eokmlc=";
   };
 
   npmWorkspace = "apps/desktop";
