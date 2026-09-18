From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/52] refine: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:42 +0000
Message-ID: <564645.patch.7f855fff86b6@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/7f855fff86b62e7b1e7482ef1214fb44c56d2b2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
index e2402c0740b8..e7c6631778e8 100644
--- a/pkgs/by-name/re/refine/package.nix
+++ b/pkgs/by-name/re/refine/package.nix
@@ -58,8 +58,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pygobject3
   ]);
 
-  strictDeps = true;
-
   mesonFlags = [ (lib.mesonBool "network_tests" false) ];
 
   dontWrapGApps = true;
