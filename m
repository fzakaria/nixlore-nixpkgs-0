From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] littlegptracker: update source hash
Date: Fri, 01 May 2026 17:14:10 +0000
Message-ID: <515546.patch.49e6324b4459@nixpkgs.nixlore.dev>
In-Reply-To: <515546@nixpkgs.nixlore.dev>
References: <515546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515546/commits/49e6324b4459366690271e84e1369576af4d862e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update source hash for `littlegptracker`, upstream `1.5.0` tag was moved

Resolves #497220

(cherry picked from commit e42c7652a1ab86965474300b4784611c24ad794e)
---
 pkgs/by-name/li/littlegptracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/littlegptracker/package.nix b/pkgs/by-name/li/littlegptracker/package.nix
index 885772e4d402..a021d05fa800 100644
--- a/pkgs/by-name/li/littlegptracker/package.nix
+++ b/pkgs/by-name/li/littlegptracker/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "djdiskmachine";
     repo = "littlegptracker";
     tag = finalAttrs.version;
-    hash = "sha256-SidrFsqAn0JQqthEoYA9H0RdF6jeCeP2Pe+UpAbbL48=";
+    hash = "sha256-j6r2iFJ3YJ3XOHwn/ENQmpZyIdMAdrWXd+EO3EWIBCw=";
   };
 
   nativeBuildInputs = [
