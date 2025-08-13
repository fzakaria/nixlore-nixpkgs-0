From: "Jacob Michels" <jacob.michels2025@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: 1.2.0 -> 1.2.1
Date: Wed, 13 Aug 2025 04:53:40 +0000
Message-ID: <433278.patch.aa1f1e0e7c48@nixpkgs.nixlore.dev>
In-Reply-To: <433278@nixpkgs.nixlore.dev>
References: <433278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433278/commits/aa1f1e0e7c48f9c5b6c0d8a95c573c318d7031e2
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index ce0c159f5a20..12ff0ee0705e 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -22,13 +22,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "lima";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "lima-vm";
     repo = "lima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vrYsIYikoN4D3bxu/JTb9lMRcL5k9S6T473dl58SDW0=";
+    hash = "sha256-90fFsS5jidaovE2iqXfe4T2SgZJz6ScOwPPYxCsCk/k=";
   };
 
   vendorHash = "sha256-8S5tAL7GY7dxNdyC+WOrOZ+GfTKTSX84sG8WcSec2Os=";
