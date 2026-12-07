From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghqr: 0.7.0 -> 0.7.1
Date: Mon, 07 Dec 2026 12:39:04 +0000
Message-ID: <598746.patch.b76b2c5d0cf3@nixpkgs.nixlore.dev>
In-Reply-To: <598746@nixpkgs.nixlore.dev>
References: <598746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598746/commits/b76b2c5d0cf3559df28a3723a93aabdb1cdf0044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghqr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghqr/package.nix b/pkgs/by-name/gh/ghqr/package.nix
index 5d4af6cc2274..e6188e948ae3 100644
--- a/pkgs/by-name/gh/ghqr/package.nix
+++ b/pkgs/by-name/gh/ghqr/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghqr";
-  version = "0.7.0";
+  version = "0.7.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "ghqr";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-LM9fPXK4Jb9p25/E1joWK2TaD3L1LaZIeMNrrjoG6/c=";
+    hash = "sha256-WFSR9jsCTyNyJLfVeCKHsRgPByXAS7RXJwGCITd200s=";
   };
 
   vendorHash = "sha256-4iqK5lfk0xTXH3qLatbW/ncrAPdRoqZJimHdTNGPI80=";
