From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minify: 2.24.23 -> 2.24.25
Date: Fri, 06 Nov 2026 15:38:24 +0000
Message-ID: <584056.patch.4eac9f55831f@nixpkgs.nixlore.dev>
In-Reply-To: <584056@nixpkgs.nixlore.dev>
References: <584056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584056/commits/4eac9f55831f55438006a6ca8914eb9a62093a11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minify/package.nix b/pkgs/by-name/mi/minify/package.nix
index 5cbf884e8257..9217e87134c2 100644
--- a/pkgs/by-name/mi/minify/package.nix
+++ b/pkgs/by-name/mi/minify/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "minify";
-  version = "2.24.23";
+  version = "2.24.25";
 
   src = fetchFromGitHub {
     owner = "tdewolff";
     repo = "minify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9OZB1OBZB2/alMrzlNZEYTP6LRnMleWZcqp+EOvd/x4=";
+    hash = "sha256-PA3bAgB+6sfUMV4E2ioDrDCuNveEBoebfF+U7tocwWs=";
   };
 
   vendorHash = "sha256-mUb7u4+jYQoRHoz5+IhSTxwq8l7jzkKayq8qyW9nBG8=";
