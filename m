From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed: Update changelog
Date: Tue, 28 Apr 2026 12:17:47 +0000
Message-ID: <514399.patch.7a1746dc57e2@nixpkgs.nixlore.dev>
In-Reply-To: <514399@nixpkgs.nixlore.dev>
References: <514399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514399/commits/7a1746dc57e269b55c0fdac7a036e93a508013cd
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zed has been superseeded by SuperDB, so the old link does not work
anymore. As the source points to zed-archive, this change makes the
changelog point to the same github repo.
---
 pkgs/by-name/ze/zed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
index 04456bd1b434..15e4982629c2 100644
--- a/pkgs/by-name/ze/zed/package.nix
+++ b/pkgs/by-name/ze/zed/package.nix
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Novel data lake based on super-structured data";
     homepage = "https://zed.brimdata.io";
-    changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       dit7ya
