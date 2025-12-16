From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] python3Packages.webexteamssdk: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:28 +0000
Message-ID: <471221.patch.7b399cd11925@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/7b399cd11925c5b3416a39c66fcb3f90ea942ffa
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webexteamssdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
index c232c51d1ba0..4c93d4f35af9 100644
--- a/pkgs/development/python-modules/webexteamssdk/default.nix
+++ b/pkgs/development/python-modules/webexteamssdk/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "CiscoDevNet";
     repo = "webexteamssdk";
     tag = "v${version}";
-    hash = "sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=";
+    hash = "sha256-BKdeN53sADwBWy+pxdEP3kThj/GPrGoOpLANQw3/Q9Y=";
   };
 
   # opsdroid still depends on webexteamssdk but package was renamed
