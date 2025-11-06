From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lego: 4.27.0 -> 4.29.0
Date: Thu, 06 Nov 2025 04:01:12 +0000
Message-ID: <459026.patch.4d1288cba132@nixpkgs.nixlore.dev>
In-Reply-To: <459026@nixpkgs.nixlore.dev>
References: <459026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459026/commits/4d1288cba132b9f60f2b3fe67e55a1a9160205f5
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/go-acme/lego/releases/tag/v4.28.0
changelog: https://github.com/go-acme/lego/releases/tag/v4.28.1
changelog: https://github.com/go-acme/lego/releases/tag/v4.29.0
---
 pkgs/by-name/le/lego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index cef96732f65f..e2dcc20aaa07 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "lego";
-  version = "4.27.0";
+  version = "4.29.0";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
     tag = "v${version}";
-    hash = "sha256-mc/aWjYvgF5PSl6Ng9oLNWAlGDjnhzEouo9LXh/PFsE=";
+    hash = "sha256-czCOrgC3Xy42KigAe+tsPRdWqxgdHFl0KN3Ei2zeyy8=";
   };
 
-  vendorHash = "sha256-648FrZqSatEYONzj03x8z8pV0WIvfYnIOcxERxYxSPw=";
+  vendorHash = "sha256-OnCtobizqDrqZTQenRPBTlUHvNx/xX34PYw8K4rgxSk=";
 
   doCheck = false;
 
