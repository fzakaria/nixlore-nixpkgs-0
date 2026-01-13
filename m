From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librenms: 25.12.0 -> 26.1.1
Date: Tue, 13 Jan 2026 18:45:50 +0000
Message-ID: <479776.patch.40127b05d6a7@nixpkgs.nixlore.dev>
In-Reply-To: <479776@nixpkgs.nixlore.dev>
References: <479776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479776/commits/40127b05d6a7a5c214ef2546f3e1b0dbf205a8c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librenms/package.nix b/pkgs/by-name/li/librenms/package.nix
index 9cd9ca43e7cb..afcbbe0994c3 100644
--- a/pkgs/by-name/li/librenms/package.nix
+++ b/pkgs/by-name/li/librenms/package.nix
@@ -27,16 +27,16 @@ let
 in
 phpPackage.buildComposerProject2 rec {
   pname = "librenms";
-  version = "25.12.0";
+  version = "26.1.1";
 
   src = fetchFromGitHub {
     owner = "librenms";
     repo = "librenms";
     tag = version;
-    hash = "sha256-d73izEdLWviOp0XcMbQ3goLWgLZupO4QtQv7WUxdfk8=";
+    hash = "sha256-UA1Ey3NH8YWXFUn9Q7uA35go16EkuMewisTPk0/ifSQ=";
   };
 
-  vendorHash = "sha256-34+srnXDto82xuITDSPEiNnbCgmZbijvpqpmwlszCEg=";
+  vendorHash = "sha256-UdGftpnnWgS5w80iCj3Y1Eyz0uU+mx/VxA091DZzkJw=";
 
   php = phpPackage;
 
