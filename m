From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.16.5 -> 1.16.6
Date: Wed, 21 Oct 2026 06:07:18 +0000
Message-ID: <576702.patch.12572f852e3d@nixpkgs.nixlore.dev>
In-Reply-To: <576702@nixpkgs.nixlore.dev>
References: <576702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576702/commits/12572f852e3d2c5c6be8da8388eae31a5fdb7e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 58812ad3e316..c6876e3689c8 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -15,16 +15,16 @@
 let
   package = buildGo127Module rec {
     pname = "terraform";
-    version = "1.16.5";
+    version = "1.16.6";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       rev = "v${version}";
-      hash = "sha256-lGgwneshh+edUl2taJWTAIkst84FTn07Df9tRKNQi/s=";
+      hash = "sha256-FG9h7CcwX2ljiVql8BQPDzbjtHtjr764r7NuH7k+9pY=";
     };
 
-    vendorHash = "sha256-1NR5xhfZrHvG8VUwAJMgKCRvfs2AA8y5KPB/IYQiQB0=";
+    vendorHash = "sha256-ZJ3Tfv1rjp0ijMjT1UD3tIW39v9IxckLW7EM/hjrI+4=";
 
     patches = [ ./provider-path-0_15.patch ];
 
