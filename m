From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libvpx: enable structuredAttrs
Date: Thu, 26 Nov 2026 10:18:03 +0000
Message-ID: <593539.patch.ca25f23e2059@nixpkgs.nixlore.dev>
In-Reply-To: <593539@nixpkgs.nixlore.dev>
References: <593539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593539/commits/ca25f23e20599419b2cf26419fe1664014f37f8f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvpx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 28104be7099a..93a4a5230b16 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -264,6 +264,8 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg = ffmpeg.override { withVpx = true; };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "WebM VP8/VP9 codec SDK";
     homepage = "https://www.webmproject.org/";
