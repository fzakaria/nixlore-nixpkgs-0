From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testkube: 2.6.3 -> 2.12.1
Date: Sun, 08 Mar 2026 03:08:48 +0000
Message-ID: <497780.patch.6d467f10f773@nixpkgs.nixlore.dev>
In-Reply-To: <497780@nixpkgs.nixlore.dev>
References: <497780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497780/commits/6d467f10f7732da9224ca1c10c50eaeec14f197c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 8eaa54e86686..63eed7df8b25 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "testkube";
-  version = "2.6.3";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "kubeshop";
     repo = "testkube";
     rev = "${finalAttrs.version}";
-    hash = "sha256-rmSViKdYFNSgK5T6OyCQEiuY737S7NYqAGuR2/SHQLE=";
+    hash = "sha256-CaWLM/6W0GZl6ogX4pyULUVIjs6m/ro4O8ZAjV771Pc=";
   };
 
-  vendorHash = "sha256-E1Ng1bHHXnFPJg/8VwJJpceZIxdbl4TwvWTMcd3sUMk=";
+  vendorHash = "sha256-fW2n64CHTIJ9dgrrgQEOcaWYdFd8UtJwrfWCa9hYR0w=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
