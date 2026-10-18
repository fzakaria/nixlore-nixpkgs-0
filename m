From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.18.1 -> 2.18.2
Date: Sun, 18 Oct 2026 01:50:26 +0000
Message-ID: <575461.patch.3721a299ccd5@nixpkgs.nixlore.dev>
In-Reply-To: <575461@nixpkgs.nixlore.dev>
References: <575461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575461/commits/3721a299ccd5a51d3aea936809cce30a5101e8f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index f32e9db211d2..042115247d7e 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.18.1";
+  version = "2.18.2";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-7smKi+uzexjMwxStpdfvV15aTKM8hkirXsSwAbZecc0=";
+    hash = "sha256-WyWgzjwoxj4aVXoATgAYuYXNc+gIQQBv9wmz5tL8tEQ=";
   };
 
-  vendorHash = "sha256-6sX5TprIiZhHi4nibcAbQoOL/0gq6gWMjUQCKOF1+2k=";
+  vendorHash = "sha256-Hi79vUDBf29GU6s60cZqvxg7hYVsUyiUj92O4AJQpxw=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
