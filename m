From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfontenc: enable structuredAttrs
Date: Wed, 21 Oct 2026 22:30:23 +0000
Message-ID: <577072.patch.129144375e55@nixpkgs.nixlore.dev>
In-Reply-To: <577072@nixpkgs.nixlore.dev>
References: <577072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577072/commits/129144375e552bf0bc07f88df159d1d6b85585cf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfontenc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libfontenc/package.nix b/pkgs/by-name/li/libfontenc/package.nix
index 3e3409ced6ae..e1a6168f0f21 100644
--- a/pkgs/by-name/li/libfontenc/package.nix
+++ b/pkgs/by-name/li/libfontenc/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X font encoding library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libfontenc";
