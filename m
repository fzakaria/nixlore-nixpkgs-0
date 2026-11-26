From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rubberband: enable strictDeps
Date: Thu, 26 Nov 2026 12:54:46 +0000
Message-ID: <593605.patch.2068e9f487ef@nixpkgs.nixlore.dev>
In-Reply-To: <593605@nixpkgs.nixlore.dev>
References: <593605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593605/commits/2068e9f487ef811b1d7c6a72c2ddd5c2c8b07da0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rubberband/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 9291a450d5f3..1e0af7211ce8 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     boost
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonEnable "jni" enableJri)
     (lib.mesonEnable "ladspa" true)
