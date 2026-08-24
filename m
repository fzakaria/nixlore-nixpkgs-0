From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhdm: 1.86 -> 1.87
Date: Mon, 24 Aug 2026 09:51:40 +0000
Message-ID: <556017.patch.4ffc1db56da7@nixpkgs.nixlore.dev>
In-Reply-To: <556017@nixpkgs.nixlore.dev>
References: <556017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556017/commits/4ffc1db56da735692ef776887c49f8a41b0106f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 2622dff4d309..945bb0a9cc44 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhdm";
   # When updating this package, also consider updating surelog
-  version = "1.86";
+  version = "1.87";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f7QJJEP/jL69DdMJOL5WQdDZU+kBnnLi2eX37AoaXls=";
+    hash = "sha256-kCCNe1elZoExc8OAtvRxwKODxCdNuVzjFQkEMntNjqI=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
