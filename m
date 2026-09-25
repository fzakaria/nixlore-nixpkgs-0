From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] weave-gitops: fix homepage
Date: Fri, 25 Sep 2026 22:33:53 +0000
Message-ID: <566989.patch.83b378cfadeb@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/83b378cfadebe5fa43774f0bf232fe90b8c4fd46
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weave-gitops/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weave-gitops/package.nix b/pkgs/by-name/we/weave-gitops/package.nix
index 195a7d5e7cd2..a9a7f45d3d28 100644
--- a/pkgs/by-name/we/weave-gitops/package.nix
+++ b/pkgs/by-name/we/weave-gitops/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://docs.gitops.weave.works";
+    homepage = "https://docs.gitops.weaveworks.org/";
     description = "Weave Gitops CLI";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.linux;
