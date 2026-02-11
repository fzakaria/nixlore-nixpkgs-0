From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.21.19 -> 2.21.21
Date: Wed, 11 Feb 2026 02:36:33 +0000
Message-ID: <489290.patch.33e33da4bd9a@nixpkgs.nixlore.dev>
In-Reply-To: <489290@nixpkgs.nixlore.dev>
References: <489290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489290/commits/33e33da4bd9a8f7f6c0a1707fd982623fc8ad8a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 158714bbc06d8256fa2e2baf2d9baef6426ccf88)
---
 pkgs/by-name/su/sub-store/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index c0930b076300..f54dc73066e8 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -15,13 +15,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.21.19";
+  version = "2.21.21";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-4Y92Cdetcj9GUMCwb6uYepv5uWI6oRI3iJFLa+Hrqxk=";
+    hash = "sha256-b8UU7MrkoWMxo7AXQSvLrmjC4PqOFSSNglW7yOFddIs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
