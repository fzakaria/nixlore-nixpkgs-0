From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 156.0.1-1 -> 158.0-1
Date: Tue, 06 Oct 2026 23:50:26 +0000
Message-ID: <571108.patch.b49e95f59007@nixpkgs.nixlore.dev>
In-Reply-To: <571108@nixpkgs.nixlore.dev>
References: <571108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571108/commits/b49e95f5900725b17c8a296f0e37ed5f4f618ae6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index d227882fa54b..a4d68fe8e239 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "156.0.1-1";
+  version = "158.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-2D6GwlqhiHdz7i6+9lWWBHZ3XHL/w9/ffCeZzYoOpLc=";
-        aarch64-linux = "sha256-v+w2zgv+HtTii3ifufOcYtaGFOE3WD/dDkTuaZmmOPk=";
+        x86_64-linux = "sha256-NLtylv7sDGgjq9+vT9UOR+nq2py0pe0W4RGpUdyesWw=";
+        aarch64-linux = "sha256-7KeEedY4K1ytwTN9fMTsv3x1khxT5qzAjyE/W5MWv6g=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
