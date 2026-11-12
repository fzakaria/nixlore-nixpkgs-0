From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libultrahdr: enable strictDeps
Date: Thu, 12 Nov 2026 12:34:23 +0000
Message-ID: <587175.patch.2f4d818e5c97@nixpkgs.nixlore.dev>
In-Reply-To: <587175@nixpkgs.nixlore.dev>
References: <587175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587175/commits/2f4d818e5c977d75260dde2c679d385cd3f2994f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libultrahdr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index c4328f72fcfb..6ba816962fd5 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -96,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   nativeInstallCheckInputs = [
