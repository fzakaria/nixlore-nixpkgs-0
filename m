From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-09-11 -> 0-unstable-2025-09-17
Date: Mon, 22 Sep 2025 23:16:06 +0000
Message-ID: <445355.patch.bf37fc50b5a6@nixpkgs.nixlore.dev>
In-Reply-To: <445355@nixpkgs.nixlore.dev>
References: <445355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445355/commits/bf37fc50b5a64159ed6f9b3fc8924c8e3651e9f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 660b295030eb..dd56d6422f4e 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-09-11";
+  version = "0-unstable-2025-09-17";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "4c9b8f6b7856de7e5598350424f243e6d17d73a6";
-    hash = "sha256-8qxq9JR+w7Dy1Mm2Y1wKDuYzRwvo5ORNZ7vdJla51EI=";
+    rev = "1ca5a2d97b0c2b93cfc32137c8922185b4f41df0";
+    hash = "sha256-g1Wc2jAlpO7voqIFvNkEF900ZZIb/nwNFL1+4ZUGU9U=";
     fetchSubmodules = false;
   };
 
