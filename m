From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libksba: enable structuredAttrs
Date: Wed, 18 Nov 2026 14:22:47 +0000
Message-ID: <589935.patch.d5ca5a0ea433@nixpkgs.nixlore.dev>
In-Reply-To: <589935@nixpkgs.nixlore.dev>
References: <589935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589935/commits/d5ca5a0ea433dd31759b254068d7241db79e4925
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libksba/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libksba/package.nix b/pkgs/by-name/li/libksba/package.nix
index dd074f81bcb8..e9483b3d6a21 100644
--- a/pkgs/by-name/li/libksba/package.nix
+++ b/pkgs/by-name/li/libksba/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     rmdir --ignore-fail-on-non-empty $out/bin
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.gnupg.org";
     description = "CMS and X.509 access library";
