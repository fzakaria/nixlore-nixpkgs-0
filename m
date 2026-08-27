From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webanalyze: 0.4.3 -> 0.4.4
Date: Thu, 27 Aug 2026 15:34:33 +0000
Message-ID: <557089.patch.4b7caef7f584@nixpkgs.nixlore.dev>
In-Reply-To: <557089@nixpkgs.nixlore.dev>
References: <557089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557089/commits/4b7caef7f5844659ba9ed59f3f13019922ddb55d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webanalyze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webanalyze/package.nix b/pkgs/by-name/we/webanalyze/package.nix
index 5bd59202d210..22758efe84ee 100644
--- a/pkgs/by-name/we/webanalyze/package.nix
+++ b/pkgs/by-name/we/webanalyze/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "webanalyze";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "rverton";
     repo = "webanalyze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mz8YPx2pr0h8QpZ/q1ikfKfzyyLn7meLFeyv2meO5NA=";
+    hash = "sha256-kTwBMTmeosfB6L1GzsXjoCvEqmpNtzDBVepbVy0AzlY=";
   };
 
   vendorHash = "sha256-GesrxrPUMvMFrVPg1t+ArMfbkNUu7CHGmk1423IFnCY=";
