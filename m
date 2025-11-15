From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boatswain: add gobject-introspection to fix build
Date: Sat, 15 Nov 2025 13:03:36 +0000
Message-ID: <461914.patch.cc0412416a46@nixpkgs.nixlore.dev>
In-Reply-To: <461914@nixpkgs.nixlore.dev>
References: <461914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461914/commits/cc0412416a4698eda4d10b38e0c5753f5bf6cb29
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boatswain/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/boatswain/package.nix b/pkgs/by-name/bo/boatswain/package.nix
index 3fa413624471..e2d4ec4bda3a 100644
--- a/pkgs/by-name/bo/boatswain/package.nix
+++ b/pkgs/by-name/bo/boatswain/package.nix
@@ -5,6 +5,7 @@
   desktop-file-utils,
   fetchFromGitLab,
   glib,
+  gobject-introspection,
   graphene,
   gtk4,
   gusb,
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     appstream
     desktop-file-utils
     glib
+    gobject-introspection
     gtk4
     json-glib
     libpeas2
