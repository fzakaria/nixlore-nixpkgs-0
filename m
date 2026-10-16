From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libx11: enable structuredAttrs
Date: Fri, 16 Oct 2026 23:28:16 +0000
Message-ID: <575035.patch.4432d0f511d7@nixpkgs.nixlore.dev>
In-Reply-To: <575035@nixpkgs.nixlore.dev>
References: <575035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575035/commits/4432d0f511d7b483c128d91430f9d25666e05a3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libx11/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
index aaf77bf3a701..7204cb9ce79a 100644
--- a/pkgs/by-name/li/libx11/package.nix
+++ b/pkgs/by-name/li/libx11/package.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Core X11 protocol client library (aka \"Xlib\")";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libx11";
