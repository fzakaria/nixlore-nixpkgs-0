From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scorecard: 5.5.0 -> 5.7.0
Date: Mon, 12 Oct 2026 02:47:07 +0000
Message-ID: <573051.patch.956f5c76cdab@nixpkgs.nixlore.dev>
In-Reply-To: <573051@nixpkgs.nixlore.dev>
References: <573051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573051/commits/956f5c76cdabe9f936eaaf4f55e6085ed988af42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scorecard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scorecard/package.nix b/pkgs/by-name/sc/scorecard/package.nix
index 641e3968ebe9..6148a99fa36f 100644
--- a/pkgs/by-name/sc/scorecard/package.nix
+++ b/pkgs/by-name/sc/scorecard/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "scorecard";
-  version = "5.5.0";
+  version = "5.7.0";
 
   src = fetchFromGitHub {
     owner = "ossf";
     repo = "scorecard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JoniiCPz6YvBXGZTxmrcka5zerzmJnb+bAKuIW6/evQ=";
+    hash = "sha256-wekYBroBMoeIbVaTr4gp6nsXLqSFKuWHBqFerh3uRV4=";
     # populate values otherwise taken care of by goreleaser,
     # unfortunately these require us to use git. By doing
     # this in postFetch we can delete .git afterwards and
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
   };
   vendorHash =
     if stdenv.hostPlatform.isLinux then
-      "sha256-MWliMIMjNR6cgkyi2KYemswtFitM8ypnz4qka/WoO0g="
+      "sha256-b/Qv6e/SFnXWz/vbO8e43koEfYuYv8YIkTeraTeCCmM="
     else
       "sha256-y9URHMmKm4JnTHb7RkrL5LaCrcp6b7DOMwNnVrO1rvo=";
 
