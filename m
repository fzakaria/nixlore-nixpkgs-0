From: "midischwarz12" <midischwarz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nh: add midischwarz12 maintainer
Date: Wed, 10 Dec 2025 00:25:50 +0000
Message-ID: <469449.patch.fe3f71773440@nixpkgs.nixlore.dev>
In-Reply-To: <469449@nixpkgs.nixlore.dev>
References: <469449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469449/commits/fe3f717734407af51ef5325f4e515196b819debf
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 788d0991a6c5ec5ae29863615e9e94f87352d957)
---
 pkgs/by-name/nh/nh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index b834c35c9d21..d463f96a2d2c 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nh";
     maintainers = with lib.maintainers; [
       NotAShelf
+      midischwarz12
       viperML
     ];
   };
