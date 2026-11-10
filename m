From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.44.5 -> 2.44.7
Date: Tue, 10 Nov 2026 08:27:02 +0000
Message-ID: <585994.patch.d6b08175364f@nixpkgs.nixlore.dev>
In-Reply-To: <585994@nixpkgs.nixlore.dev>
References: <585994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585994/commits/d6b08175364f4df06f3a549c29a9920bfc8172dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sub-store/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 1b43ef6fb15d..b2e306c8c491 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.44.5";
+  version = "2.44.7";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-Z4iFVoW4+zRfVkJ8wVmnUWmCGzeT9tFiUgfRlGnEtWQ=";
+    hash = "sha256-uzA9ENkfMoz8egMx683+jiS7QBXJWN+qq1sDebvgVKg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
