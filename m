From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: add missing system libs
Date: Wed, 04 Nov 2026 18:28:58 +0000
Message-ID: <583273.patch.ef8f92781ea1@nixpkgs.nixlore.dev>
In-Reply-To: <583273@nixpkgs.nixlore.dev>
References: <583273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583273/commits/ef8f92781ea10a90d09e92e55433d3d2c50577a9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ze/zed-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 7f3a00c9b82b..4afe4b496944 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   protobuf,
   fontconfig,
+  aws-lc,
   libgit2,
   openssl,
   sqlite,
@@ -155,6 +156,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   buildInputs = [
+    aws-lc
     libgit2
     sqlite
     zlib
