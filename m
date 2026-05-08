From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.meminfo: 1.1.1-unstable-2022-03-25 -> 0-unstable-2022-03-25
Date: Fri, 08 May 2026 14:24:01 +0000
Message-ID: <518077.patch.9377f31714b4@nixpkgs.nixlore.dev>
In-Reply-To: <518077@nixpkgs.nixlore.dev>
References: <518077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518077/commits/9377f31714b40aacf4a4d8e0cd00d706ce23ed41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/meminfo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/meminfo/default.nix b/pkgs/development/php-packages/meminfo/default.nix
index 0d2d83153be6..64e91dec2ed0 100644
--- a/pkgs/development/php-packages/meminfo/default.nix
+++ b/pkgs/development/php-packages/meminfo/default.nix
@@ -6,7 +6,7 @@
 }:
 
 buildPecl rec {
-  version = "1.1.1-unstable-2022-03-25";
+  version = "0-unstable-2022-03-25";
   pname = "meminfo";
 
   src = fetchFromGitHub {
