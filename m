From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flood-for-transmission: set meta.changelog
Date: Tue, 13 Jan 2026 04:27:13 +0000
Message-ID: <479566.patch.bc68dfbf3b5e@nixpkgs.nixlore.dev>
In-Reply-To: <479566@nixpkgs.nixlore.dev>
References: <479566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479566/commits/bc68dfbf3b5e3dd33a7ba347ecf2f059ab04d7d3
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index 9f92ac7b247b..ab366845f429 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -35,6 +35,7 @@ buildNpmPackage (finalAttrs: {
     description = "Flood clone for Transmission";
     homepage = "https://github.com/johman10/flood-for-transmission";
     downloadPage = "https://github.com/johman10/flood-for-transmission/releases";
+    changelog = "https://github.com/johman10/flood-for-transmission/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ al3xtjames ];
     platforms = lib.platforms.all;
