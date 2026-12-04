From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efm-langserver: 0.0.57 -> 0.0.58
Date: Fri, 04 Dec 2026 21:25:11 +0000
Message-ID: <597669.patch.66e7a9247999@nixpkgs.nixlore.dev>
In-Reply-To: <597669@nixpkgs.nixlore.dev>
References: <597669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597669/commits/66e7a9247999ba01e1c5b57bfa1b4ff1fe0d0e2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efm-langserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ef/efm-langserver/package.nix b/pkgs/by-name/ef/efm-langserver/package.nix
index fb15cd9b59bb..e012f5d1c051 100644
--- a/pkgs/by-name/ef/efm-langserver/package.nix
+++ b/pkgs/by-name/ef/efm-langserver/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "efm-langserver";
-  version = "0.0.57";
+  version = "0.0.58";
 
   src = fetchFromGitHub {
     owner = "mattn";
     repo = "efm-langserver";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-LWpm5DyHhrSAGxfwEAM0HABPwfsvWEHZ22U93wdldTw=";
+    sha256 = "sha256-Qsd2i01jFC5/MBZ/xgPGXOehr2kPZxKBcVNROPFFxnM=";
   };
 
   vendorHash = "sha256-3Rz/9p1moT3rQPY3/lka9HZ16T00+bAWCc950IBTkFE=";
