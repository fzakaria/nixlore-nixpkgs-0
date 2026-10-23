From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: 2.4.1 -> 2.4.3
Date: Fri, 23 Oct 2026 21:50:59 +0000
Message-ID: <578064.patch.281d773e913c@nixpkgs.nixlore.dev>
In-Reply-To: <578064@nixpkgs.nixlore.dev>
References: <578064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578064/commits/281d773e913c74cde3ed5963cd5047ab5192b288
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 199288724565..ebd37659a7ad 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule rec {
   pname = "containerd";
-  version = "2.4.1";
+  version = "2.4.3";
 
   __structuredAttrs = true;
 
@@ -30,7 +30,7 @@ buildGoModule rec {
     owner = "containerd";
     repo = "containerd";
     tag = "v${version}";
-    hash = "sha256-wp4cP3kYm1k9ZPj9B37dQx8//1Ept8aIfZseob9Nyv0=";
+    hash = "sha256-LbxuYewsHj1FA9/UHM8eo9cVycN3fZo+t0tc7KYMdO0=";
   };
 
   postPatch = ''
