From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-08-26 -> 0-unstable-2025-08-30
Date: Sun, 31 Aug 2025 12:45:40 +0000
Message-ID: <438888.patch.7868c7f41a8d@nixpkgs.nixlore.dev>
In-Reply-To: <438888@nixpkgs.nixlore.dev>
References: <438888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438888/commits/7868c7f41a8dd1b294fc90fab8f36a7c1c24d7c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index d19bcbc56f1e..356a72cb6a52 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-08-26";
+  version = "0-unstable-2025-08-30";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "d85436e9a34a27ed2c3dd77767574717e22ccf85";
-    hash = "sha256-3uD9vo/Gg4YjLSrGT3x+XfkVOseV9+JN07TxzVOv/5w=";
+    rev = "0a3c816da9be581f3b567df9f05b73533f5c9384";
+    hash = "sha256-OAOQgHAojYadrv6bn2kXGHYisB928zW0c1g2Hx3jK50=";
     fetchSubmodules = false;
   };
 
