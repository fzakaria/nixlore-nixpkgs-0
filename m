From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bsc: 3.3.12 -> 3.4.0
Date: Sun, 25 Oct 2026 10:54:43 +0000
Message-ID: <578748.patch.47577fb64753@nixpkgs.nixlore.dev>
In-Reply-To: <578748@nixpkgs.nixlore.dev>
References: <578748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578748/commits/47577fb6475301c7247ccb50fad947a9be19c580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bsc/package.nix b/pkgs/by-name/bs/bsc/package.nix
index a8c8688ea5f0..f80392ce6bac 100644
--- a/pkgs/by-name/bs/bsc/package.nix
+++ b/pkgs/by-name/bs/bsc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bsc";
-  version = "3.3.12";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "IlyaGrebnov";
     repo = "libbsc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3dFwmThnDzbXB6m/rDfbSz4DZAlIsm4gUOT7YwexpKA=";
+    hash = "sha256-wVAKgCgxGiRYZWWvzoFRzngnorq6usuNYuNHq+tH5dY=";
   };
 
   enableParallelBuilding = true;
