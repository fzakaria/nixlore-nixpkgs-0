From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbeaker-cli: 44.0.2 -> 44.0.5
Date: Thu, 12 Nov 2026 11:00:39 +0000
Message-ID: <587128.patch.d8a887bf929a@nixpkgs.nixlore.dev>
In-Reply-To: <587128@nixpkgs.nixlore.dev>
References: <587128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587128/commits/d8a887bf929a853bf335978ca72efea2fb225098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index 64b08c5836f7..d2814221cd8b 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -13,20 +13,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitbeaker-cli";
-  version = "44.0.2";
+  version = "44.0.5";
 
   src = fetchFromGitHub {
     owner = "jdalrymple";
     repo = "gitbeaker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S3YtbE+3dy0dlmgYGj8cxpb2SD1XGefp9EPN/wyg1FY=";
+    hash = "sha256-FR2i5aIlJXjOzqKoH3Mb5AcTlLvEeL7h8kakQA5hmbw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-NaGJkvN+ZcVhTXql6gEFm3ISTDLh5vIAf5b7tUFKZFU=";
+    hash = "sha256-O39LqxfqP4gMFyJMSrTlGwT8PW/ES+4vrVtGhs/gkxY=";
   };
 
   nativeBuildInputs = [
