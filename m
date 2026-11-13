From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshamble: 0.3.10 -> 0.5.1
Date: Fri, 13 Nov 2026 17:24:31 +0000
Message-ID: <587769.patch.536c742de6c4@nixpkgs.nixlore.dev>
In-Reply-To: <587769@nixpkgs.nixlore.dev>
References: <587769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587769/commits/536c742de6c43eb237aa32d12be44064d847f87c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshamble/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshamble/package.nix b/pkgs/by-name/ss/sshamble/package.nix
index 9f89911ab9b3..9e425722585d 100644
--- a/pkgs/by-name/ss/sshamble/package.nix
+++ b/pkgs/by-name/ss/sshamble/package.nix
@@ -9,16 +9,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sshamble";
-  version = "0.3.10";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "runZeroInc";
     repo = "sshamble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptZePWmFIqBftD+QVy9zPatRThxEOCZwk59eVNDFMn0=";
+    hash = "sha256-3MZvCZD4WzyHuGhjoA/fOYJC3LDyjFaUyB7ZeLjqLeE=";
   };
 
-  vendorHash = "sha256-plPV8JZHq2i4Lp1BI5vakOxr9VQJc8MIq8gm3hVTndw=";
+  vendorHash = "sha256-ZQzObWXljkSsjAOnveT6YY+Lzc9oK/JxiFLRKkXHQBc=";
 
   # Disabled because tests rely on network requests
   disabledTests = [
