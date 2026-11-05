From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdav: 5.17.2 -> 5.17.3
Date: Thu, 05 Nov 2026 09:01:01 +0000
Message-ID: <583527.patch.685db80140c3@nixpkgs.nixlore.dev>
In-Reply-To: <583527@nixpkgs.nixlore.dev>
References: <583527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583527/commits/685db80140c34262bf5966f68544f90a8f9dc9fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdav/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index ad52119e5ffd..04fd918924d6 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "webdav";
-  version = "5.17.2";
+  version = "5.17.3";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zYp+Z2iwucRdiwcKGc/9dB/MoZAuQ4OLllwGWaHow8Q=";
+    hash = "sha256-IU5KTb6izbITYT+39D28D2A3XlT8TOEc+8EBKb/yOhE=";
   };
 
-  vendorHash = "sha256-YK4bfLGHR05uS9k1wZHO3KL1JR9/PpCehVPQ57/1TO4=";
+  vendorHash = "sha256-sEzp1rv97bAGhC+nJ3J88eQ5fSYaIpERHcZDY95YLUI=";
 
   __darwinAllowLocalNetworking = true;
 
