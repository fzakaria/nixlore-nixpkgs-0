From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tumbler: 4.20.1 -> 4.20.2
Date: Sun, 02 Aug 2026 00:47:12 +0000
Message-ID: <548282.patch.b4d683f842aa@nixpkgs.nixlore.dev>
In-Reply-To: <548282@nixpkgs.nixlore.dev>
References: <548282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548282/commits/b4d683f842aaba9f2771b38513d53671f3716ead
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/tumbler/-/compare/tumbler-4.20.1...tumbler-4.20.2
---
 pkgs/by-name/tu/tumbler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tumbler/package.nix b/pkgs/by-name/tu/tumbler/package.nix
index 721c7601ef34..c3da5643c3a7 100644
--- a/pkgs/by-name/tu/tumbler/package.nix
+++ b/pkgs/by-name/tu/tumbler/package.nix
@@ -25,14 +25,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tumbler";
-  version = "4.20.1";
+  version = "4.20.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
     repo = "tumbler";
     tag = "tumbler-${finalAttrs.version}";
-    hash = "sha256-p4lAFNvCakqrsDa2FP0xbc/khx6eYqAlHwWkk8yEB7Y=";
+    hash = "sha256-jLSJr3QUl6f1gpdfKw8ycb2+hw9sr1cudBeBwJWI1mk=";
   };
 
   nativeBuildInputs = [
