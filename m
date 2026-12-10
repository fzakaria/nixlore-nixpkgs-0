From: "rozodru" <rozodru@andmc.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetrio-desktop: 10 -> 11
Date: Thu, 10 Dec 2026 15:26:54 +0000
Message-ID: <600374.patch.781c422d4bc1@nixpkgs.nixlore.dev>
In-Reply-To: <600374@nixpkgs.nixlore.dev>
References: <600374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600374/commits/781c422d4bc18fe8d3916d9268ba4a936a277df5
X-GitHub-Login: rozoandmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tetr.io/about/desktop/history/
---
 pkgs/by-name/te/tetrio-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index df6ddd4381e4..ddb4235319b6 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -15,17 +15,17 @@
 let
   inherit (stdenv.hostPlatform) isDarwin system;
 
-  version = "10";
+  version = "11";
 
   srcs = {
     x86_64-linux = fetchzip {
       url = "https://tetr.io/about/desktop/builds/${version}/TETR.IO%20Setup.deb";
-      hash = "sha256-2FtFCajNEj7O8DGangDecs2yeKbufYLx1aZb3ShnYvw=";
+      hash = "sha256-/PYQXtzcIdAdJGycrrRDSsNPmPHehOGdFY2YdVv02Lc=";
       nativeBuildInputs = [ dpkg ];
     };
     aarch64-darwin = fetchurl {
       url = "https://tetr.io/about/desktop/builds/${version}/TETR.IO%20Setup%20arm64.dmg";
-      hash = "sha256-PbK9XEynpii35p6DQYiPbaRM4guPazWd5N4Dr2O4H24=";
+      hash = "sha256-muqL1GUM27XdPzeFpYfOjXvuD7V0i5RsIMcxb3nmwm8=";
     };
   };
 in
