From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 141.0-1 -> 141.0.2-1
Date: Wed, 06 Aug 2025 23:47:02 +0000
Message-ID: <431626.patch.a44ce1aa5b7b@nixpkgs.nixlore.dev>
In-Reply-To: <431626@nixpkgs.nixlore.dev>
References: <431626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431626/commits/a44ce1aa5b7b64d000153354f3a40da3af145841
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index a72a5fad89d4..d88d544db3a6 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -37,7 +37,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "141.0-1";
+  version = "141.0.2-1";
 in
 
 stdenv.mkDerivation {
@@ -47,9 +47,9 @@ stdenv.mkDerivation {
     url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        i686-linux = "sha256-nF9sGMMzLmVJapTyiU8y0ICIl26i+eloAHKJSVvSeuY=";
-        x86_64-linux = "sha256-mlvZ0faAXra6oZ4nsq6hiIgk/byoa0EmThvAkGpqQiU=";
-        aarch64-linux = "sha256-AfMmwQtfjWY0ImwQ/M+1liU3IzaxBVkIVLxSEQ7YTCw=";
+        i686-linux = "sha256-EJESQKThWsXj0MCXptjLGoebl5cyTVb1hNm7Z8tmN6E=";
+        x86_64-linux = "sha256-dCn+XmPmWkrkoJVeMitwvgwrdIzkGYx3alb4oA09Nk8=";
+        aarch64-linux = "sha256-iZ/YBIxHA2E5o1RuEQt6MQI3NxdIq768lmscP0V1FWg=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
