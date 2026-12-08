From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnspec: 14.17.0 -> 14.18.0
Date: Tue, 08 Dec 2026 22:02:54 +0000
Message-ID: <599591.patch.6ca7df4c8a84@nixpkgs.nixlore.dev>
In-Reply-To: <599591@nixpkgs.nixlore.dev>
References: <599591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599591/commits/6ca7df4c8a84dff9c65aa60f77c85d9b87febd80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
index fedf01439c20..01dafe90320e 100644
--- a/pkgs/by-name/cn/cnspec/package.nix
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -9,18 +9,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cnspec";
-  version = "14.17.0";
+  version = "14.18.0";
 
   src = fetchFromGitHub {
     owner = "mondoohq";
     repo = "cnspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-utd3amwczzLleVu4gLT2yQDhlau6LrehhQlOhRTmJQY=";
+    hash = "sha256-YsvfuQnfHQVqGMGOvh7INRN2UT3Y4oHe1wcJAJEtp3w=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-8bcTH53y4pal60hKbcyzYMxqJCgweU7SrrzTOKhgMVE=";
+  vendorHash = "sha256-MaXgZPkTZ+KhQGS9EYIqSGg8vVyRfKdCQljS2YTUbkE=";
 
   subPackages = [ "apps/cnspec" ];
 
