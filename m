From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-10-17 -> 0-unstable-2025-10-22
Date: Thu, 23 Oct 2025 13:13:26 +0000
Message-ID: <454893.patch.d1a5c248176a@nixpkgs.nixlore.dev>
In-Reply-To: <454893@nixpkgs.nixlore.dev>
References: <454893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454893/commits/d1a5c248176a9292e60b2dcd0f4201c6192a0c0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 5e5012860ba0..92b1ad63fdf7 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-10-17";
+  version = "0-unstable-2025-10-22";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "20b1482ea8b55d51fc21c60718dc934d763c918b";
-    hash = "sha256-+sfewMFnvq4zJO6KCvii9qF8LdAd+5Rqk2GJcJrJAeI=";
+    rev = "42241ec50d438ce9ef1f2b90a7b2cdd1bfa5f51d";
+    hash = "sha256-5vm9ht3nZ3ELODN+J5PfAOWrxIUCyvsIxbf29geSYrA=";
     fetchSubmodules = false;
   };
 
