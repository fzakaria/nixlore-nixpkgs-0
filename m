From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ouster-sdk: 1.0.1 -> 2.0.0
Date: Fri, 27 Nov 2026 13:58:11 +0000
Message-ID: <594143.patch.1fc57a36bb3b@nixpkgs.nixlore.dev>
In-Reply-To: <594143@nixpkgs.nixlore.dev>
References: <594143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594143/commits/1fc57a36bb3bd49de887315c8d1ee59e24185488
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouster-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
index 2af3297d19bf..e98f4581fdc7 100644
--- a/pkgs/by-name/ou/ouster-sdk/package.nix
+++ b/pkgs/by-name/ou/ouster-sdk/package.nix
@@ -35,13 +35,13 @@ in
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   pname = "ouster-sdk";
-  version = "1.0.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "ouster-lidar";
     repo = "ouster-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tiytOySeS/uOzGPyFK6UjnOq5XaXWy5LK3wuEsZ/WN8=";
+    hash = "sha256-MSZgFsilOzgVkbmvaxlvxUzyRJ8J0gUyJLBCz/AtJXE=";
   };
 
   strictDeps = true;
