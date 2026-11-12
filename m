From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah-unwrapped: 1.46.0 -> 1.46.1
Date: Thu, 12 Nov 2026 01:11:49 +0000
Message-ID: <586985.patch.79acbdd49437@nixpkgs.nixlore.dev>
In-Reply-To: <586985@nixpkgs.nixlore.dev>
References: <586985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586985/commits/79acbdd494373484621b693b43d725ad6d7c58a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildah-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildah-unwrapped/package.nix b/pkgs/by-name/bu/buildah-unwrapped/package.nix
index 3f16978b66da..8cbe21cdf932 100644
--- a/pkgs/by-name/bu/buildah-unwrapped/package.nix
+++ b/pkgs/by-name/bu/buildah-unwrapped/package.nix
@@ -18,7 +18,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "buildah";
-  version = "1.46.0";
+  version = "1.46.1";
 
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     owner = "podman-container-tools";
     repo = "buildah";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Y2p2AMrS0yeMcO+UCDc7Ryn/ii3+CSunkcSGWYaYC8=";
+    hash = "sha256-66awp37Fd+lhiCrOojIosAKFiulv857d8/8zNEa9ytg=";
   };
 
   outputs = [
