From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfmt: 0.6.0 -> 1.0.0
Date: Thu, 19 Nov 2026 09:27:33 +0000
Message-ID: <590300.patch.175f8439731f@nixpkgs.nixlore.dev>
In-Reply-To: <590300@nixpkgs.nixlore.dev>
References: <590300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590300/commits/175f8439731f718ef426861be4a6b10b91604532
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockerfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dockerfmt/package.nix b/pkgs/by-name/do/dockerfmt/package.nix
index 1d03a6063159..9d305b9deb61 100644
--- a/pkgs/by-name/do/dockerfmt/package.nix
+++ b/pkgs/by-name/do/dockerfmt/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dockerfmt";
-  version = "0.6.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "reteps";
     repo = "dockerfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1MkDS4KQzh3BBWShsqMl1I55bZvZewtgMcFbhTMhPhw=";
+    hash = "sha256-6a/sbnxZYGCaqz7H+YYLaaOg70y6lV21exeyuOeSDKw=";
   };
 
-  vendorHash = "sha256-RSVujjyQUSqAg2pXuVNMglxOJ4qk+HF/J+gQEYNDqkg=";
+  vendorHash = "sha256-Fx4i+9mFy3tkFNVS5v8wP0KGsVgHOCIjk6QePJhH+c4=";
 
   subPackages = [ "." ];
 
