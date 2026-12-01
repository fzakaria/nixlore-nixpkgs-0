From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdav: 5.17.3 -> 5.18.0
Date: Tue, 01 Dec 2026 15:53:35 +0000
Message-ID: <596155.patch.abd1024ad1b3@nixpkgs.nixlore.dev>
In-Reply-To: <596155@nixpkgs.nixlore.dev>
References: <596155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596155/commits/abd1024ad1b3c2d7423191973dc8932cb2374b2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdav/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index 04fd918924d6..e3751ab73117 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "webdav";
-  version = "5.17.3";
+  version = "5.18.0";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IU5KTb6izbITYT+39D28D2A3XlT8TOEc+8EBKb/yOhE=";
+    hash = "sha256-sG3q81B9Nj6dcCDWUiHG1f0k35Of5jcnTyKPMIWBCJE=";
   };
 
-  vendorHash = "sha256-sEzp1rv97bAGhC+nJ3J88eQ5fSYaIpERHcZDY95YLUI=";
+  vendorHash = "sha256-j6SnaYOloE7l684DI9KyqPASbOuvq7DJN8IYNmm9GNg=";
 
   __darwinAllowLocalNetworking = true;
 
