From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxkbcommon: enable strictDeps
Date: Fri, 20 Nov 2026 18:11:12 +0000
Message-ID: <590942.patch.bc4d75d012a1@nixpkgs.nixlore.dev>
In-Reply-To: <590942@nixpkgs.nixlore.dev>
References: <590942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590942/commits/bc4d75d012a1ca62c392c4b2677679b7eabf4bdf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbcommon_8/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 7c96341eb86c..e8fbcb000953 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     xkbcomp
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dxkb-config-root=${xkeyboard_config}/etc/X11/xkb"
     "-Dxkb-config-extra-path=/etc/xkb" # default=$sysconfdir/xkb ($out/etc)
