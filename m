From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/90] libxcvt: enable structuredAttrs
Date: Sat, 07 Nov 2026 22:41:00 +0000
Message-ID: <584726.patch.294a6c052a38@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/294a6c052a385d8c8e0ebec40828990a288f0002
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcvt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcvt/package.nix b/pkgs/by-name/li/libxcvt/package.nix
index 0688e25aa636..a0bda8431fda 100644
--- a/pkgs/by-name/li/libxcvt/package.nix
+++ b/pkgs/by-name/li/libxcvt/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "VESA CVT standard timing modeline generation library & utility";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcvt";
