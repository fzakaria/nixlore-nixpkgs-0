From: "ranidspace" <dev@ranid.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxdumpclient: change description
Date: Thu, 07 May 2026 00:55:35 +0000
Message-ID: <517498.patch.6d862671833e@nixpkgs.nixlore.dev>
In-Reply-To: <517498@nixpkgs.nixlore.dev>
References: <517498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517498/commits/6d862671833ee7abcd76534e3b24809eaa77b5ef
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requested in #512900
---
 pkgs/by-name/nx/nxdumpclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nx/nxdumpclient/package.nix b/pkgs/by-name/nx/nxdumpclient/package.nix
index 74012b42af1c..95ee7a99b689 100644
--- a/pkgs/by-name/nx/nxdumpclient/package.nix
+++ b/pkgs/by-name/nx/nxdumpclient/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "A client program for dumping over USB with nxdumptool";
+    description = "Client program for dumping over USB with nxdumptool";
     homepage = "https://github.com/v1993/nxdumpclient";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ ranidspace ];
