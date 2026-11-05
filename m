From: "Ran" <153046887+RanEigen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change build function to buildGoModule
Date: Thu, 05 Nov 2026 17:15:16 +0000
Message-ID: <583690.patch.67af094f4e66@nixpkgs.nixlore.dev>
In-Reply-To: <583690@nixpkgs.nixlore.dev>
References: <583690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583690/commits/67af094f4e66309dc578c0f9688e05d4718b5b80
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index b954efdd92db..8a128a913164 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gitea-actions-runner";
   version = "5.4.0";
 
