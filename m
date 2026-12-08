From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libkrun: mark badPlatforms = lib.platforms.darwin
Date: Tue, 08 Dec 2026 16:17:53 +0000
Message-ID: <599472.patch.e931c40e6cdd@nixpkgs.nixlore.dev>
In-Reply-To: <599472@nixpkgs.nixlore.dev>
References: <599472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599472/commits/e931c40e6cdd11bca55b311d7a45d973c9e8ebc6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index 3c30d9c1575d..a33faec1401c 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -128,5 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
       nrabulinski
     ];
     platforms = libkrunfw'.meta.platforms;
+    badPlatforms = lib.platforms.darwin;
   };
 })
