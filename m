From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-07-08 -> 0-unstable-2025-07-17
Date: Thu, 17 Jul 2025 23:03:34 +0000
Message-ID: <426232.patch.affce0bfd044@nixpkgs.nixlore.dev>
In-Reply-To: <426232@nixpkgs.nixlore.dev>
References: <426232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426232/commits/affce0bfd044c044e9af3b07302d80d4b611d91f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 334caa0e95e8..619806cc2a6f 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-07-08";
+  version = "0-unstable-2025-07-17";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "bc8d29cb2f6248c9f6fbbc9a7625634c070b8f67";
-    hash = "sha256-XpqQxL2aC0xfRVrPAj7gERIHI1Po3d5DGOrY9raNB14=";
+    rev = "4fd6eb1694aeac7a1ea4d6754c9d888501911cd8";
+    hash = "sha256-l4MH6wLDqTP+z8dVxDjyzDlX7KTZSDOptp/EVqxXUxc=";
     fetchSubmodules = false;
   };
 
