From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: 1.12.3 -> 1.12.4
Date: Thu, 27 Nov 2025 02:05:22 +0000
Message-ID: <465464.patch.6c6313ddf93d@nixpkgs.nixlore.dev>
In-Reply-To: <465464@nixpkgs.nixlore.dev>
References: <465464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465464/commits/6c6313ddf93dc5d95f7f95be569b3080630b9d42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb2a50b3c01dde1947f2e92305bd9f7518f6c36a)
---
 pkgs/by-name/ty/typora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 4b2bf17854a7..d05f154aa131 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -22,7 +22,7 @@
 
 let
   pname = "typora";
-  version = "1.12.3";
+  version = "1.12.4";
 
   src =
     fetchurl
@@ -32,14 +32,14 @@ let
             "https://download.typora.io/linux/typora_${version}_amd64.deb"
             "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
           ];
-          hash = "sha256-Ha+lI7JkCI/ISGAzb5MhDYTEsYZBhVw1H8lzHcz9JOs=";
+          hash = "sha256-P3wgzMVcyvmXM/w24kPgYGOfSaAh+SFzgeoJoasEmH8=";
         };
         aarch64-linux = {
           urls = [
             "https://download.typora.io/linux/typora_${version}_arm64.deb"
             "https://downloads.typoraio.cn/linux/typora_${version}_arm64.deb"
           ];
-          hash = "sha256-qyyIH8jhjZnhzX1/FZno7dIDwANvuLHDL6TsMMD336Y=";
+          hash = "sha256-tQFCppOeeWJK8ovf71LPJRVteOJ8XbbNojhV4QLmVJ0=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
