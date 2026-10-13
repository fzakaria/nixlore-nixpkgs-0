From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0.0.5-unstable-2026-10-02 -> sdk-v0.0.5-unstable-2026-10-13
Date: Tue, 13 Oct 2026 15:02:59 +0000
Message-ID: <573625.patch.dd1795ad4335@nixpkgs.nixlore.dev>
In-Reply-To: <573625@nixpkgs.nixlore.dev>
References: <573625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573625/commits/dd1795ad4335330479e0cc3c92b836f4962cfaaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index abc25b097da8..a95003638c7d 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0.0.5-unstable-2026-10-02";
+  version = "sdk-v0.0.5-unstable-2026-10-13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "e752025f46d6ab6357e7df98e169e7357b033293";
-    hash = "sha256-A4iXr7hJo+0TTfNntx5f197XiSKPTIkiejjrBKzYTUQ=";
+    rev = "6b6442578ea7d6844d2260cc6da3b14e97980f06";
+    hash = "sha256-s/BxBhGYdB1A4DJz75ygQZE8HdFyITQrU3Vdz6gWmUU=";
   };
 
   nativeBuildInputs = [ bun ];
