From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libvorbis: enable structuredAttrs
Date: Thu, 26 Nov 2026 21:40:24 +0000
Message-ID: <593863.patch.3f6434ca0892@nixpkgs.nixlore.dev>
In-Reply-To: <593863@nixpkgs.nixlore.dev>
References: <593863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593863/commits/3f6434ca0892505eab8ab7063805473a116db75f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvorbis/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvorbis/package.nix b/pkgs/by-name/li/libvorbis/package.nix
index 122ccc5b2fe0..6dde6f776811 100644
--- a/pkgs/by-name/li/libvorbis/package.nix
+++ b/pkgs/by-name/li/libvorbis/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed s/\-mno\-ieee\-fp// -i {configure,configure.ac}
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Vorbis audio compression reference implementation";
     homepage = "https://xiph.org/vorbis/";
