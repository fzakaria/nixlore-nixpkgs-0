From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vips: enable strictDeps
Date: Sun, 06 Dec 2026 20:36:54 +0000
Message-ID: <598450.patch.69571e50ad9b@nixpkgs.nixlore.dev>
In-Reply-To: <598450@nixpkgs.nixlore.dev>
References: <598450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598450/commits/69571e50ad9bd98a09b27849c357e4a74ba1abf0
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/vi/vips/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 43e091ef3a68..bf2f547f33a1 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     docbook-xsl-nons
     gobject-introspection
