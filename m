From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdvdread: enable structuredAttrs
Date: Fri, 06 Nov 2026 17:45:22 +0000
Message-ID: <584107.patch.706c54343732@nixpkgs.nixlore.dev>
In-Reply-To: <584107@nixpkgs.nixlore.dev>
References: <584107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584107/commits/706c543437322f871c90264380aac8415d37d357
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdread/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdvdread/package.nix b/pkgs/by-name/li/libdvdread/package.nix
index cbcade98ee36..24ba9ca9b876 100644
--- a/pkgs/by-name/li/libdvdread/package.nix
+++ b/pkgs/by-name/li/libdvdread/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s dvdread $out/include/libdvdread
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://dvdnav.mplayerhq.hu/";
     description = "Library for reading DVDs";
