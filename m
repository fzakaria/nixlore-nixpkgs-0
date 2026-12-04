From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:06:53 +0000
Message-ID: <597398.patch.c9e7f6e9af10@nixpkgs.nixlore.dev>
In-Reply-To: <597398@nixpkgs.nixlore.dev>
References: <597398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597398/commits/c9e7f6e9af105055ec4121e1c67e982c2fab62f0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoclue2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/geoclue2/package.nix b/pkgs/by-name/ge/geoclue2/package.nix
index a2cf3a7ee8ee..5864301d9461 100644
--- a/pkgs/by-name/ge/geoclue2/package.nix
+++ b/pkgs/by-name/ge/geoclue2/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     intltool
