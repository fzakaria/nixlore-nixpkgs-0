From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libxcursor: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:08 +0000
Message-ID: <590940.patch.69bcc850daf4@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/69bcc850daf424802d88b008fb677355b8357f44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcursor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcursor/package.nix b/pkgs/by-name/li/libxcursor/package.nix
index 0a7cbcbfe3a5..56ffec530027 100644
--- a/pkgs/by-name/li/libxcursor/package.nix
+++ b/pkgs/by-name/li/libxcursor/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X11 Cursor management library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcursor";
