From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcb-proto: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:37:29 +0000
Message-ID: <577030.patch.c30f7f6c0ed4@nixpkgs.nixlore.dev>
In-Reply-To: <577030@nixpkgs.nixlore.dev>
References: <577030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577030/commits/c30f7f6c0ed4380c3308a9191df1cdb59fe96648
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcb-proto/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xc/xcb-proto/package.nix b/pkgs/by-name/xc/xcb-proto/package.nix
index d5fd73e2f42c..47c3e7061b75 100644
--- a/pkgs/by-name/xc/xcb-proto/package.nix
+++ b/pkgs/by-name/xc/xcb-proto/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XML-XCB protocol descriptions used by libxcb for the X11 protocol & extensions";
     homepage = "https://gitlab.freedesktop.org/xorg/proto/xcbproto";
