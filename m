From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbeaker-cli: 44.0.5 -> 44.1.10
Date: Wed, 25 Nov 2026 01:09:37 +0000
Message-ID: <592768.patch.2a1a16a7075a@nixpkgs.nixlore.dev>
In-Reply-To: <592768@nixpkgs.nixlore.dev>
References: <592768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592768/commits/2a1a16a7075a98530d445af2ef91ba5f39276c12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index d2814221cd8b..482dbfc69564 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -13,20 +13,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitbeaker-cli";
-  version = "44.0.5";
+  version = "44.1.10";
 
   src = fetchFromGitHub {
     owner = "jdalrymple";
     repo = "gitbeaker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FR2i5aIlJXjOzqKoH3Mb5AcTlLvEeL7h8kakQA5hmbw=";
+    hash = "sha256-V4jXhJlkyAHNqWWZHU/SuTRTuQyil52u/QTF7Pz9CGQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-O39LqxfqP4gMFyJMSrTlGwT8PW/ES+4vrVtGhs/gkxY=";
+    hash = "sha256-UuZ38Bw7wjbEwDrPCnoVBvI6sidJePJmKG80PVMmBCo=";
   };
 
   nativeBuildInputs = [
