From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 158.0-1 -> 159.0-1
Date: Fri, 30 Oct 2026 10:05:48 +0000
Message-ID: <580904.patch.dffd4b5e1370@nixpkgs.nixlore.dev>
In-Reply-To: <580904@nixpkgs.nixlore.dev>
References: <580904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580904/commits/dffd4b5e1370797adff08ae63937f01290e1a918
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index a4d68fe8e239..b948b1a9ba11 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "158.0-1";
+  version = "159.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-NLtylv7sDGgjq9+vT9UOR+nq2py0pe0W4RGpUdyesWw=";
-        aarch64-linux = "sha256-7KeEedY4K1ytwTN9fMTsv3x1khxT5qzAjyE/W5MWv6g=";
+        x86_64-linux = "sha256-p5ajyA4MVlBIeWo0K46vTRKGCBGcdEfEPstUVcYy9Jw=";
+        aarch64-linux = "sha256-vwocJ1HGrBDCB3sOCcpPw81uCTbCXbHI9ZGz9zYgb1U=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
