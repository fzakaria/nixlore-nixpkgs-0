From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-12-28 -> 0-unstable-2026-01-08
Date: Thu, 08 Jan 2026 11:52:09 +0000
Message-ID: <478050.patch.25c90819610d@nixpkgs.nixlore.dev>
In-Reply-To: <478050@nixpkgs.nixlore.dev>
References: <478050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478050/commits/25c90819610d76178ee4b1d03ba5854f7b5ddd2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 42cbbb1cc178..0e14c5041266 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-12-28";
+  version = "0-unstable-2026-01-08";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "1611cc951fa772cfca09c38fe2d981f6da5d20b8";
-    hash = "sha256-lFyHFg6u0G6E5fEOYt/N55LrLOHDCiZ6OA+NAZABkGE=";
+    rev = "ceefddd3b46e03cb98c0bf088676d7b6be6021a1";
+    hash = "sha256-IWaqL55dK3HEv6DTSjuQObKNgSEfvBdiD9RmfDSaQ0M=";
     fetchSubmodules = false;
   };
 
