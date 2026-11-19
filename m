From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schedctl: 1.3.0 -> 1.3.1
Date: Thu, 19 Nov 2026 08:07:11 +0000
Message-ID: <590271.patch.49bf9d9c7f67@nixpkgs.nixlore.dev>
In-Reply-To: <590271@nixpkgs.nixlore.dev>
References: <590271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590271/commits/49bf9d9c7f67cc5c748708610a3f7d3d57f91709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schedctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schedctl/package.nix b/pkgs/by-name/sc/schedctl/package.nix
index 023af336ac00..923425d40413 100644
--- a/pkgs/by-name/sc/schedctl/package.nix
+++ b/pkgs/by-name/sc/schedctl/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "schedctl";
-  version = "1.3.0";
+  version = "1.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "schedkit";
     repo = "schedctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-59m9hJjB2f6s+a4IgjppXRLpwXKEuXimiCl2Av6WXJ4=";
+    hash = "sha256-NkymKxIA2tIVrOc1H91F/1gT7h7i3iuJhD7z7Md5dX4=";
   };
 
-  vendorHash = "sha256-ZjHa6frReZHnmnszEwO9SdGlWph1Fo5GxWC3UMCbs0Q=";
+  vendorHash = "sha256-Tq5V+SMO1EaZ06HMsI5YqjD16EBRCk7y+FfMIv8guGk=";
   proxyVendor = true;
 
   subPackages = [ "." ];
