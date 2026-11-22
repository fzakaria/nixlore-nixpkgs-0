From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blocky: 0.36.0 -> 0.37.0
Date: Sun, 22 Nov 2026 01:58:26 +0000
Message-ID: <591556.patch.329da0e7d640@nixpkgs.nixlore.dev>
In-Reply-To: <591556@nixpkgs.nixlore.dev>
References: <591556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591556/commits/329da0e7d6403d2fd120293c67cce74422b9bde4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blocky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blocky/package.nix b/pkgs/by-name/bl/blocky/package.nix
index 2570512088ac..7313ee7ff235 100644
--- a/pkgs/by-name/bl/blocky/package.nix
+++ b/pkgs/by-name/bl/blocky/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "blocky";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "0xERR0R";
     repo = "blocky";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CkvBJRhAU1mIAV5yYsWEHuvsQiDwI1k/avppNjmXsck=";
+    hash = "sha256-RLK5Bleu3TGEL1ti7R5kRVtUOCZfj9jOHnAbDRQ1Rsw=";
   };
 
   # needs network connection and fails at
   # https://github.com/0xERR0R/blocky/blob/development/resolver/upstream_resolver_test.go
   doCheck = false;
 
-  vendorHash = "sha256-YGQYm/JbitlfvEAZ+akfV0l19swMSMycg6PYrWhIskk=";
+  vendorHash = "sha256-LSlyRhhW6q4d7bahDJ5qF4H2ajzp+vWOAwxG+2JFqVY=";
 
   ldflags = [
     "-s"
