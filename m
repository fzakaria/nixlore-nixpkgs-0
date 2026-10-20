From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapids-cmake: 26.08.00 -> 26.10.00
Date: Tue, 20 Oct 2026 11:46:20 +0000
Message-ID: <576366.patch.9dbb842c1279@nixpkgs.nixlore.dev>
In-Reply-To: <576366@nixpkgs.nixlore.dev>
References: <576366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576366/commits/9dbb842c127915de7d66cb1b3584564403c6a890
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapids-cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapids-cmake/package.nix b/pkgs/by-name/ra/rapids-cmake/package.nix
index fd115bedbe5a..ed003da1d5da 100644
--- a/pkgs/by-name/ra/rapids-cmake/package.nix
+++ b/pkgs/by-name/ra/rapids-cmake/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rapids-cmake";
-  version = "26.08.00";
+  version = "26.10.00";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "rapidsai";
     repo = "rapids-cmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bkdeEr7nXL59WTv5x6EsHENuFft41mC4hD3Ke73NVjA=";
+    hash = "sha256-6w90XfVJPL05pMyVV2AaCi9PRkECfMDz3qM3Lfb3pc0=";
   };
 
   dontConfigure = true;
