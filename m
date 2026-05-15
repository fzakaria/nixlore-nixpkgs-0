From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-fuse: 3.0.21 -> 3.0.22
Date: Fri, 15 May 2026 05:30:49 +0000
Message-ID: <520322.patch.b3b49615bde0@nixpkgs.nixlore.dev>
In-Reply-To: <520322@nixpkgs.nixlore.dev>
References: <520322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520322/commits/b3b49615bde0e7cd2ab5b529cc7733949e1cdc1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-fuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
index 7f101e69c4fe..bc6db4358974 100644
--- a/pkgs/by-name/se/seadrive-fuse/package.nix
+++ b/pkgs/by-name/se/seadrive-fuse/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-fuse";
-  version = "3.0.21";
+  version = "3.0.22";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-fuse";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SAosWgcqxK99leKGYJ7F8zuraOiBz49/AJjTQ/PeEwQ=";
+    hash = "sha256-2uw6MpB2whgcPcfplVUBR7XXJ1l/1Z6RMNOzieBPA74=";
   };
 
   nativeBuildInputs = [
