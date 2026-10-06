From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] rpm: use lua5_5
Date: Tue, 06 Oct 2026 00:30:07 +0000
Message-ID: <570680.patch.e599fcda79c9@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/e599fcda79c982c567bfde55c23cbcde9d59e93d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22f3dc78d56..44f4fd5eea48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2746,7 +2746,7 @@ with pkgs;
   rpatool = with python3Packages; toPythonApplication rpatool;
 
   rpm = callPackage ../tools/package-management/rpm {
-    lua = lua5_4;
+    lua = lua5_5;
   };
 
   rubocop = rubyPackages.rubocop;
