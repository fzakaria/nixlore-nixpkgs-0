From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webanalyze: 0.4.4 -> 0.4.5
Date: Sun, 06 Sep 2026 14:09:22 +0000
Message-ID: <560562.patch.1a1924492573@nixpkgs.nixlore.dev>
In-Reply-To: <560562@nixpkgs.nixlore.dev>
References: <560562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560562/commits/1a1924492573965e154ec0bbece345a0a3550ca2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webanalyze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webanalyze/package.nix b/pkgs/by-name/we/webanalyze/package.nix
index 22758efe84ee..8582426ac7f3 100644
--- a/pkgs/by-name/we/webanalyze/package.nix
+++ b/pkgs/by-name/we/webanalyze/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "webanalyze";
-  version = "0.4.4";
+  version = "0.4.5";
 
   src = fetchFromGitHub {
     owner = "rverton";
     repo = "webanalyze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kTwBMTmeosfB6L1GzsXjoCvEqmpNtzDBVepbVy0AzlY=";
+    hash = "sha256-7o052R7G207BgdR0rRPm6ox4qrkxRJjEmqvXTO+PQAc=";
   };
 
   vendorHash = "sha256-GesrxrPUMvMFrVPg1t+ArMfbkNUu7CHGmk1423IFnCY=";
