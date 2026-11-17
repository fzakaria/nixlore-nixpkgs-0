From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berglas: 2.0.18 -> 2.0.19
Date: Tue, 17 Nov 2026 23:49:51 +0000
Message-ID: <589692.patch.bf6c354922cc@nixpkgs.nixlore.dev>
In-Reply-To: <589692@nixpkgs.nixlore.dev>
References: <589692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589692/commits/bf6c354922cc15f4113cc6a0fd1718d6a858853a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/berglas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/berglas/package.nix b/pkgs/by-name/be/berglas/package.nix
index 4c66ed45c006..571f1166aaec 100644
--- a/pkgs/by-name/be/berglas/package.nix
+++ b/pkgs/by-name/be/berglas/package.nix
@@ -35,16 +35,16 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "berglas";
-  version = "2.0.18";
+  version = "2.0.19";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "berglas";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/0mbhuuHBSCHJ6d5RanCEDmMMQr3Orklax14eyUNDk4=";
+    sha256 = "sha256-i8Wosl4SN5zZCx2YYCzhUASfnQrzGQgnmjRzdJf3aag=";
   };
 
-  vendorHash = "sha256-7T7aH9d652BydS3yiMV5lzR6XX0Jn1J89CNq4A/c4CY=";
+  vendorHash = "sha256-+O9AUl4SeplUvxlIsZGxrIsscjEJWU9hR4FvekkzFS0=";
 
   ldflags = [
     "-s"
