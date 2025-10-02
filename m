From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] typora: 1.12.2 -> 1.12.3
Date: Thu, 02 Oct 2025 04:27:26 +0000
Message-ID: <447898.patch.55eb22df1d13@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/55eb22df1d13a5f79270882c00e0637032a1a504
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 4a87315d3a67..4b2bf17854a7 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -22,7 +22,7 @@
 
 let
   pname = "typora";
-  version = "1.12.2";
+  version = "1.12.3";
 
   src =
     fetchurl
@@ -32,14 +32,14 @@ let
             "https://download.typora.io/linux/typora_${version}_amd64.deb"
             "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
           ];
-          hash = "sha256-g5GB4hc1cphnOXcVV+YR+YULJOzWAslio3yXjW9MGOk=";
+          hash = "sha256-Ha+lI7JkCI/ISGAzb5MhDYTEsYZBhVw1H8lzHcz9JOs=";
         };
         aarch64-linux = {
           urls = [
             "https://download.typora.io/linux/typora_${version}_arm64.deb"
             "https://downloads.typoraio.cn/linux/typora_${version}_arm64.deb"
           ];
-          hash = "sha256-br9kn3P4Pzbef6u581YcX8c0uiB/c1pKqGogLX3sruw=";
+          hash = "sha256-qyyIH8jhjZnhzX1/FZno7dIDwANvuLHDL6TsMMD336Y=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
