From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix: yarn deps hash
Date: Sun, 07 Dec 2025 05:12:11 +0000
Message-ID: <468618.patch.b9becf1674e4@nixpkgs.nixlore.dev>
In-Reply-To: <468618@nixpkgs.nixlore.dev>
References: <468618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468618/commits/b9becf1674e41791d923270652323fd60c4e4985
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index f15df810ddbc..5d9455ea9aec 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-MjJEicYwpXqgaH4c7KAAMek2lwAxT6796plFzt5E6dE=";
+    hash = "sha256-Hlc/UMPfZCBbBcmCzmNgDSX+uH8WDEIp/KE9H5jYr2Y=";
   };
 
   pname = "actual-server";
