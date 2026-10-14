From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexora: 0.3.1 -> 0.3.2
Date: Wed, 14 Oct 2026 15:17:11 +0000
Message-ID: <574035.patch.7bad7f9a996d@nixpkgs.nixlore.dev>
In-Reply-To: <574035@nixpkgs.nixlore.dev>
References: <574035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574035/commits/7bad7f9a996de54ed611fee57e35f227c1956c6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hexora/package.nix b/pkgs/by-name/he/hexora/package.nix
index e4ad7d16238c..425e9ee7edae 100644
--- a/pkgs/by-name/he/hexora/package.nix
+++ b/pkgs/by-name/he/hexora/package.nix
@@ -12,7 +12,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hexora";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -20,12 +20,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "rushter";
     repo = "hexora";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xBg8Rrtwgg8Obi7JOPwdRXwoQKL8skCY72vLJA/VPRk=";
+    hash = "sha256-c0+E9Lc9EY14O423Vp5GGmCHzHXkbAhFztyxF4695x8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Xc6CcJ6s8X7T04W2SP7XT2rKGh2TatkaCxP2sSUC+2Y=";
+    hash = "sha256-QIFgq1e4qRJillhln6jyJfRZS6oMwlUlaDADWnhr2qE=";
   };
 
   build-system = [
