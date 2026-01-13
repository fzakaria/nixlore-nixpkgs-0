From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gerrit: Add changelog link to meta data
Date: Tue, 13 Jan 2026 16:10:48 +0000
Message-ID: <479732.patch.00b95f0b6ff4@nixpkgs.nixlore.dev>
In-Reply-To: <479732@nixpkgs.nixlore.dev>
References: <479732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479732/commits/00b95f0b6ff4709a38404808e43d81b1ee15b974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 49b3948ca75e5649dac8e8141c0260f9d5fd1311)
---
 pkgs/by-name/ge/gerrit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index a6e237bc2e55..50d7c41e2f49 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -50,6 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gerritcodereview.com/index.md";
     license = lib.licenses.asl20;
     description = "Web based code review and repository management for the git version control system";
+    changelog = "https://www.gerritcodereview.com/${lib.versions.majorMinor finalAttrs.version}.html";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [
       flokli
