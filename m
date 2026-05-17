From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinny-unwrapped: add ryand56 as maintainer
Date: Sun, 17 May 2026 19:27:04 +0000
Message-ID: <521349.patch.858465487d05@nixpkgs.nixlore.dev>
In-Reply-To: <521349@nixpkgs.nixlore.dev>
References: <521349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521349/commits/858465487d05bd53b39765fb8d92ba7b7b57dd0d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb6fa1041271cc6ad24e7a7156e4f0ca3bf7ddce)
---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index daf6598cb33e..bddf77db30db 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -38,6 +38,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       abbe
       rebmit
+      ryand56
     ];
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
