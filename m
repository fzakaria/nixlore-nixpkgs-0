From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfixes: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:16:21 +0000
Message-ID: <576352.patch.07d98aec5c8c@nixpkgs.nixlore.dev>
In-Reply-To: <576352@nixpkgs.nixlore.dev>
References: <576352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576352/commits/07d98aec5c8c178137dbfa96078a463df26faee7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxfixes/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxfixes/package.nix b/pkgs/by-name/li/libxfixes/package.nix
index 995e1632509c..8e3e987cadbe 100644
--- a/pkgs/by-name/li/libxfixes/package.nix
+++ b/pkgs/by-name/li/libxfixes/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Xlib-based library for the XFIXES Extension";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxfixes";
