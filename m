From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstream-server-go: 1.8.1 -> 1.8.2
Date: Wed, 26 Nov 2025 12:51:55 +0000
Message-ID: <465247.patch.5db2f612cd37@nixpkgs.nixlore.dev>
In-Reply-To: <465247@nixpkgs.nixlore.dev>
References: <465247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465247/commits/5db2f612cd37a65e512cd3a363431b06073e10c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7995012668bb74d339856a3d66700a58be1fe272)
---
 pkgs/by-name/ce/certstream-server-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
index f95dcabf35db..e9db9bfa7966 100644
--- a/pkgs/by-name/ce/certstream-server-go/package.nix
+++ b/pkgs/by-name/ce/certstream-server-go/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule rec {
   pname = "certstream-server-go";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "d-Rickyy-b";
     repo = "certstream-server-go";
     tag = "v${version}";
-    hash = "sha256-ashuwJjWrKjVtjPzBLmXX7EMFX0nlxs4B53pBP2G3Bo=";
+    hash = "sha256-06CoeGPOsJItqUuXbBo2Wxhn2KwqbjpCA8GE1Ng7978=";
   };
 
   vendorHash = "sha256-+7wL6JA5sNRNJQKelVkEVCZ5pqOlmn8o7Um2g6rsIlc=";
