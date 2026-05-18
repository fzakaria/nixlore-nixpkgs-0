From: =?utf-8?q?Anna_Fr=C3=BChling?= <git@annafruehling.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cobang: 2.3.1 -> 2.5.2
Date: Mon, 18 May 2026 11:04:32 +0000
Message-ID: <521537.patch.b0938815544a@nixpkgs.nixlore.dev>
In-Reply-To: <521537@nixpkgs.nixlore.dev>
References: <521537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521537/commits/b0938815544a7edf92240466ea3fdbb9da9854af
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index a359d7546564..a9346115640b 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cobang";
-  version = "2.3.1";
+  version = "2.5.2";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8qnF1w4zNYdH3QrzBnNjsPnOSMMD48H2tcTxPkemGEM=";
+    hash = "sha256-q28pSvEqWy56qNh7aE05PB6l3Hpu7eazz52REmQDYhY=";
   };
 
   nativeBuildInputs = [
