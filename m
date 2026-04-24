From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyman: 3.11.0 -> 3.16.1
Date: Fri, 24 Apr 2026 08:26:47 +0000
Message-ID: <513020.patch.54a91dd6c66d@nixpkgs.nixlore.dev>
In-Reply-To: <513020@nixpkgs.nixlore.dev>
References: <513020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513020/commits/54a91dd6c66d9d65f198dfa97559c13655ef55ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
index 1bf7f953f0ca..b35188ce56fd 100644
--- a/pkgs/by-name/pr/proxyman/package.nix
+++ b/pkgs/by-name/pr/proxyman/package.nix
@@ -7,11 +7,11 @@
 }:
 let
   pname = "proxyman";
-  version = "3.11.0";
+  version = "3.16.1";
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/proxyman-windows-linux/releases/download/${version}/Proxyman-${version}.AppImage";
-    hash = "sha256-hzpSei0gR9apcJ6AVNoiqSUJLMvP0V/6STmGKeUg5vI=";
+    hash = "sha256-rykOZVrh3MATFDzwLS7gEj5sMD9udsWAi+68Quqzk0c=";
   };
 
   appimageContents = appimageTools.extract {
