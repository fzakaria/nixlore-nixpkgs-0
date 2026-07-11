From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timbl: 6.11 -> 7.0
Date: Sat, 11 Jul 2026 10:10:38 +0000
Message-ID: <540697.patch.ef6c51885165@nixpkgs.nixlore.dev>
In-Reply-To: <540697@nixpkgs.nixlore.dev>
References: <540697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540697/commits/ef6c51885165df4c0d52ac3ae4461d2d129ce00e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
index c61967494d49..d0199417d798 100644
--- a/pkgs/by-name/ti/timbl/package.nix
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timbl";
-  version = "6.11";
+  version = "7.0";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "timbl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DzHVUb+inFQ4Z0zrAUuO1+4775ZLMp/gDyN8x7z8EKI=";
+    hash = "sha256-JmbeXqk5zg2Cqmnr4dIVqKrdy4fMUhP/syHNZIILQ6c=";
   };
 
   nativeBuildInputs = [
