From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpng: enable strictDeps
Date: Fri, 02 Oct 2026 12:39:29 +0000
Message-ID: <569430.patch.4f2fca8bf5b9@nixpkgs.nixlore.dev>
In-Reply-To: <569430@nixpkgs.nixlore.dev>
References: <569430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569430/commits/4f2fca8bf5b95b23798a487081ab60a8bbf9a87a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpng/package.nix b/pkgs/by-name/li/libpng/package.nix
index 7d52bcffb378..8e7c0a4b5c2a 100644
--- a/pkgs/by-name/li/libpng/package.nix
+++ b/pkgs/by-name/li/libpng/package.nix
@@ -46,6 +46,8 @@ stdenv'.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ zlib ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   passthru = {
