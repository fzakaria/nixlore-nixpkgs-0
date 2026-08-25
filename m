From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitcomet: move env variable into env
Date: Tue, 25 Aug 2026 12:09:07 +0000
Message-ID: <556384.patch.a0e5a77fb0cc@nixpkgs.nixlore.dev>
In-Reply-To: <556384@nixpkgs.nixlore.dev>
References: <556384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556384/commits/a0e5a77fb0cc74b31cd9a3abead4dfbb3a3c1292
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitcomet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
index 484e0efc656b..656d9c6053e3 100644
--- a/pkgs/by-name/gi/gitcomet/package.nix
+++ b/pkgs/by-name/gi/gitcomet/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  GIT_PAGER = "cat";
+  env.GIT_PAGER = "cat";
   dontUseCargoParallelTests = true;
 
   postInstall = ''
