From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libxt: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:13 +0000
Message-ID: <590940.patch.a2fe1eb72bdd@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/a2fe1eb72bddb8883c11541647951e8ed6160394
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxt/package.nix b/pkgs/by-name/li/libxt/package.nix
index 67cce20e315f..cc4e7b80bd8d 100644
--- a/pkgs/by-name/li/libxt/package.nix
+++ b/pkgs/by-name/li/libxt/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Toolkit Intrinsics library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxt";
