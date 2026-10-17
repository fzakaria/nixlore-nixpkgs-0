From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keifu: 0.6.0 -> 0.7.0
Date: Sat, 17 Oct 2026 15:52:24 +0000
Message-ID: <575309.patch.b197b6cdd833@nixpkgs.nixlore.dev>
In-Reply-To: <575309@nixpkgs.nixlore.dev>
References: <575309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575309/commits/b197b6cdd833aae9b982f9758ab68301863d61dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keifu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keifu/package.nix b/pkgs/by-name/ke/keifu/package.nix
index ac28ca06cb3b..82613b741609 100644
--- a/pkgs/by-name/ke/keifu/package.nix
+++ b/pkgs/by-name/ke/keifu/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "keifu";
-  version = "0.6.0";
+  version = "0.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "trasta298";
     repo = "keifu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bHKOItxZQk9sY1p3sxANJgor7QPRvanAA9OL370Ybbs=";
+    hash = "sha256-IV6IAB5XarQ91PSi1/1cjjM+R4oGejVzvWNPPOK5NH4=";
   };
 
-  cargoHash = "sha256-qS9kSj7SaDtKJx3Zv5u4Xe0q0fzkRWbVv0fHSyjxVYc=";
+  cargoHash = "sha256-WM+FLo+YH0gWIlSs2WfXjfGpNWN8Vk2fPQ9lIYxE88Y=";
 
   nativeBuildInputs = [
     pkg-config
