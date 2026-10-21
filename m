From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpciaccess: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:31:37 +0000
Message-ID: <577028.patch.239881b19703@nixpkgs.nixlore.dev>
In-Reply-To: <577028@nixpkgs.nixlore.dev>
References: <577028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577028/commits/239881b19703fe35106fbb95985be5a66b7800ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpciaccess/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
index a9b96e07c577..8b41c2c172b5 100644
--- a/pkgs/by-name/li/libpciaccess/package.nix
+++ b/pkgs/by-name/li/libpciaccess/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Generic PCI access library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libpciaccess";
