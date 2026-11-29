From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambuddy: 1.3.1 -> 1.3.2
Date: Sun, 29 Nov 2026 07:33:33 +0000
Message-ID: <594927.patch.c3fe76639362@nixpkgs.nixlore.dev>
In-Reply-To: <594927@nixpkgs.nixlore.dev>
References: <594927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594927/commits/c3fe76639362cbde6d6a2650533fa8e7fd54de5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambuddy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
index 361b426673dd..0947192fcd66 100644
--- a/pkgs/by-name/ba/bambuddy/package.nix
+++ b/pkgs/by-name/ba/bambuddy/package.nix
@@ -54,13 +54,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bambuddy";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "maziggy";
     repo = "bambuddy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iM4JQnh7qWiMkEVfw6yke2JXQN/kR7OP8CLwSrJ3ZhM=";
+    hash = "sha256-e+/9EWQ1Peba2a7epk99rAKeN7u9jDrr2ArVvZ/aHek=";
   };
 
   strictDeps = true;
