From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpredict: 2.6 -> 2.7
Date: Sun, 01 Nov 2026 23:16:31 +0000
Message-ID: <581992.patch.664c3b8dcb05@nixpkgs.nixlore.dev>
In-Reply-To: <581992@nixpkgs.nixlore.dev>
References: <581992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581992/commits/664c3b8dcb056339fc925d47b476ecc2eae3c13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpredict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
index ded54735cc00..2b015b35abd3 100644
--- a/pkgs/by-name/gp/gpredict/package.nix
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpredict";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "csete";
     repo = "gpredict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OlE0NycV/4h6LA+BnRxfBo0+9yWMM4qEHrs+mVx04do=";
+    hash = "sha256-l61llS0e1blzjWCWeNLpCCBeIQdhGIZNub29Bl94rEU=";
   };
 
   strictDeps = true;
