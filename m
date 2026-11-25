From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: 1.31.8.1 -> 1.31.9.1
Date: Wed, 25 Nov 2026 00:36:25 +0000
Message-ID: <592753.patch.99166d29ea02@nixpkgs.nixlore.dev>
In-Reply-To: <592753@nixpkgs.nixlore.dev>
References: <592753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592753/commits/99166d29ea027ff6089eb3188327726c30bd24bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://openresty.org/en/changelog-1031009.html

Fixes: CVE-2026-123007
Fixes: CVE-2026-123633
Fixes: CVE-2026-121810
Fixes: CVE-2026-123634
Fixes: CVE-2026-113425
Fixes: CVE-2026-125283
Fixes: CVE-2026-118899
Fixes: CVE-2026-120967
Fixes: CVE-2026-120993
Fixes: CVE-2026-123640
(cherry picked from commit f3e18b59278b4948f31557bcb15fedc78edc6cb1)
---
 pkgs/servers/http/openresty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 1084bdefba4a..438d24a43fd4 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -18,12 +18,12 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "openresty";
-  version = "1.31.8.1";
+  version = "1.31.9.1";
   nginxVersion = lib.concatStringsSep "." (lib.init (lib.splitString "." version));
 
   src = fetchurl {
     url = "https://openresty.org/download/openresty-${version}.tar.gz";
-    hash = "sha256-tWnGO0IPgKSshGby3v/nPtk6t2ACZTLgOcNlhAmpl/Q=";
+    hash = "sha256-cdSZNb3Bhtr8H0sKi6RNuhv0q8jKUtRiHyA57I/cyV8=";
   };
 
   # generic.nix applies fixPatch on top of every patch defined there.
