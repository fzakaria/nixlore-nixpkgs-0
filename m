From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.18.0 -> 2.18.1
Date: Mon, 05 Oct 2026 15:17:48 +0000
Message-ID: <570548.patch.3ea5cdee0a18@nixpkgs.nixlore.dev>
In-Reply-To: <570548@nixpkgs.nixlore.dev>
References: <570548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570548/commits/3ea5cdee0a18a64f8fd66b804647f3dc64a1f08f
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/muety/wakapi/compare/2.18.0...2.18.1

Changelog: https://github.com/muety/wakapi/releases/tag/2.18.1
---
 pkgs/by-name/wa/wakapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index cb36af4fdc9b..f32e9db211d2 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.18.0";
+  version = "2.18.1";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-OjspvyjD+3SQdJwkfdDRYUWY1Ryqtwr6DqrLESlqcDo=";
+    hash = "sha256-7smKi+uzexjMwxStpdfvV15aTKM8hkirXsSwAbZecc0=";
   };
 
-  vendorHash = "sha256-4hmBS/9E7YfsYpjcC7sP0MatCVPR55s9Ac/9YEe2FK8=";
+  vendorHash = "sha256-6sX5TprIiZhHi4nibcAbQoOL/0gq6gWMjUQCKOF1+2k=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
