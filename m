From: "Sandro Marques" <me@sandro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add unzip as dependency
Date: Sat, 11 Jul 2026 15:08:25 +0000
Message-ID: <540781.patch.d784d7a3a6a4@nixpkgs.nixlore.dev>
In-Reply-To: <540781@nixpkgs.nixlore.dev>
References: <540781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540781/commits/d784d7a3a6a4e6660466c1d4033291417549dcd1
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes `unzip` available to Unity Hub, similar ot #500431.

It is required when installing module "Android SDK & NDK Tools" for [Unity 2022.3 LTS (2022.3.22f1)](https://unity.com/releases/editor/whats-new/2022.3.22f1).
This Unity version is the latest one [supported by VRChat](https://creators.vrchat.com/sdk/upgrade/current-unity-version/).
---
 pkgs/by-name/un/unityhub/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 71388456cc17..f59a771f63cc 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
         libxrandr
         xdg-utils
         p7zip
+        unzip
 
         # GTK filepicker
         gsettings-desktop-schemas
