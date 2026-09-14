From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-fast-export: 231118 -> 260405
Date: Mon, 14 Sep 2026 09:29:18 +0000
Message-ID: <563146.patch.6bd9f8a5f966@nixpkgs.nixlore.dev>
In-Reply-To: <563146@nixpkgs.nixlore.dev>
References: <563146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563146/commits/6bd9f8a5f9663193b3808044480787a1ad2aa258
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fast-export/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
index c12e760bf495..52e3ba6cf3fe 100644
--- a/pkgs/by-name/gi/git-fast-export/package.nix
+++ b/pkgs/by-name/gi/git-fast-export/package.nix
@@ -11,22 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fast-export";
-  version = "231118";
+  version = "260405";
 
   src = fetchFromGitHub {
     owner = "frej";
     repo = "fast-export";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JUy0t2yzd4bI7WPGG1E8L1topLfR5leV/WTU+u0bCyM=";
+    hash = "sha256-8bZXTW0dKdkd49KGUyHl+cdmYqUtppzkwV1cLJsUzWE=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/frej/fast-export/commit/a3d0562737e1e711659e03264e45cb47a5a2f46d.patch?full_index=1";
-      hash = "sha256-vZOHnb5lXO22ElCK4oWQKCcPIqRyZV5axWfZqa84V1Y=";
-    })
-  ];
-
   nativeBuildInputs = [
     gitMinimal
     makeWrapper
