From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.28.2 -> 2.29.0
Date: Mon, 17 Aug 2026 20:35:27 +0000
Message-ID: <553705.patch.63e87d746d04@nixpkgs.nixlore.dev>
In-Reply-To: <553705@nixpkgs.nixlore.dev>
References: <553705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553705/commits/63e87d746d04e99ff5c87a5bba66f666d55cc9ef
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 79a8898abce6..045bb3cf4626 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.28.2";
-  npmDepsHash = "sha256-t0+Z6kDPRa5wCxkmQfzzXS0Y22s9w8vNXYaxrYlf3+Y=";
+  version = "2.29.0";
+  npmDepsHash = "sha256-Hml6oEZxNY6jK+dEDeA6KxfWa7k3/iqkUtlGRwHkO7U=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kSjCuKYbUaKtCqSTelJ02yO7FMgeTnChItNK1oaAIxc=";
+    hash = "sha256-naLrqLe5ED5c9OWBAlyP+1ar8wrcAxCEVaAsRDnQpgs=";
   };
 
   npmWorkspace = "apps/desktop";
