From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_17/20]_h2o:_2.3.0-rolling-2026-11-02_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-11-04?=
Date: Fri, 06 Nov 2026 08:12:55 +0000
Message-ID: <583911.patch.d51cfecf943e@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/d51cfecf943e6a0c93e41d9a3b08bb90b5c560fa
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d453caf42889a33aaefa21f6dd9410efda9e79c)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 7dc3dfe99f2c..2d31df8d2435 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-02";
+  version = "2.3.0-rolling-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "7bbb3e39bf03027344f36b4650e5383c3b6b1014";
-    hash = "sha256-Fiz02pGnbG6PAT3VL+1BuxqsUqrXnW6NKxiWmKBeufM=";
+    rev = "1b5ef77ebc3a6ec94ce297a87a9c644fa048ba3f";
+    hash = "sha256-z8teg5zzxRyLMjKyb+el76bbI4/paFpsbL0Nd/e1qy8=";
   };
 
   outputs = [
