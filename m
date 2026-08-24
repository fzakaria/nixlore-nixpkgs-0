From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zennotes-desktop: 2.36.0 -> 2.38.0
Date: Mon, 24 Aug 2026 19:37:07 +0000
Message-ID: <556176.patch.f989e1d1fbc5@nixpkgs.nixlore.dev>
In-Reply-To: <556176@nixpkgs.nixlore.dev>
References: <556176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556176/commits/f989e1d1fbc5cfab25897a36b5490e73ada38ed6
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 8b721f487f98..e6afe21fa7fd 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.36.0";
-  npmDepsHash = "sha256-5Zc9jzhF5vL8Aj0K91gRdF6zL1Czsxp7ClsohDkvY68=";
+  version = "2.38.0";
+  npmDepsHash = "sha256-MM7Nxs3vUYrp9CBcJbKNjOZy9qEO7nWRfGMBqgfPbHQ=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Eoi8NAQ5AlysCLMQejLWjKgM1c2WyLUK3Et+Ye5hT4=";
+    hash = "sha256-KLKXdsyiqX308qbM3zGuZOMmGi3UBjO8rYZ9Dcvz+bg=";
   };
 
   npmWorkspace = "apps/desktop";
