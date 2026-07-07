From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-markdownlint: 0-unstable-2026-06-17 -> 0-unstable-2026-12-01
Date: Tue, 07 Jul 2026 22:10:04 +0000
Message-ID: <539394.patch.4b7a9e5ea27d@nixpkgs.nixlore.dev>
In-Reply-To: <539394@nixpkgs.nixlore.dev>
References: <539394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539394/commits/4b7a9e5ea27d8e0e83450e0e0dce54550fff1aab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-markdownlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-markdownlint/package.nix b/pkgs/by-name/co/coc-markdownlint/package.nix
index 1a64fe49494e..501d3712bc8b 100644
--- a/pkgs/by-name/co/coc-markdownlint/package.nix
+++ b/pkgs/by-name/co/coc-markdownlint/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-markdownlint";
-  version = "0-unstable-2026-06-17";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-markdownlint";
-    rev = "56458cb4ffe81f70e23fafef276dc5eaf8e74061";
-    hash = "sha256-FUWJoT8h/Hz8cOUY71TLDYCsWXPxWdT0NNdrhryOlWA=";
+    rev = "efe8c71992e81756164da3e2667e4c4f5916f8bc";
+    hash = "sha256-54jdnqySOWyemK9GnDuAbq43yDsQxRp4eu+Rdh6QbSI=";
   };
 
-  npmDepsHash = "sha256-MuWfnvRWJXEnIa46WBrnhqKHzPe0TAOWuBOMK3XsxcM=";
+  npmDepsHash = "sha256-ya6pDl2lyT4o8BdZzeSfsUZ/uzGIriemyyxNvT3j40M=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
