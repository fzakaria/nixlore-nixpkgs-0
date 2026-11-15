From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: 3.3.2 -> 3.3.3
Date: Sun, 15 Nov 2026 17:57:56 +0000
Message-ID: <588685.patch.ad1a6f983049@nixpkgs.nixlore.dev>
In-Reply-To: <588685@nixpkgs.nixlore.dev>
References: <588685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588685/commits/ad1a6f983049b1d6e84391cfe3793dc8c0ff91ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index ef62b12a6aea..ff2d91ffd49b 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasm";
-  version = "3.3.2";
+  version = "3.3.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EdouardBERGE";
     repo = "rasm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iYJ1if5Bpj7ygR01A8/J3unr4t7iwHN8goP8ftX8y+I=";
+    hash = "sha256-V+plrsgwfNl+laGAKBujmo1RaaAI9O6TCTG4Tml8hpc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
