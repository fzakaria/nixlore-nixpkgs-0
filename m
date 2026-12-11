From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.17.0 -> 14.20.1
Date: Fri, 11 Dec 2026 07:48:30 +0000
Message-ID: <600659.patch.32766b6aff4f@nixpkgs.nixlore.dev>
In-Reply-To: <600659@nixpkgs.nixlore.dev>
References: <600659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600659/commits/32766b6aff4f1fd98c1b5fecee6d21f198de8b27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mondoohq/cnspec/compare/v14.17.0...v14.20.1

Changelog: https://github.com/mondoohq/cnspec/releases/tag/v14.20.1
---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index fedf01439c20..1f8089f7f339 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.17.0";
+  version = "14.20.1";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-utd3amwczzLleVu4gLT2yQDhlau6LrehhQlOhRTmJQY=";
+    hash = "sha256-BfWIGLXfKdU2YMVaeuXrgXh3wKenw7ff6fPDbc++fOI=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-8bcTH53y4pal60hKbcyzYMxqJCgweU7SrrzTOKhgMVE=";
+  vendorHash = "sha256-IRmdfLO49v7B16EqUwQbaCVQB50uBVpaMPgQfqR+Iio=";
 
   subPackages = [ "apps/cnspec" ];
 
