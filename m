From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-mtpfs: 1.0.0 -> 1.0.1
Date: Mon, 09 Nov 2026 06:04:11 +0000
Message-ID: <585277.patch.0298c4e6369d@nixpkgs.nixlore.dev>
In-Reply-To: <585277@nixpkgs.nixlore.dev>
References: <585277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585277/commits/0298c4e6369dd8484d82dc3fc11cd90de58ec14e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/go/go-mtpfs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-mtpfs/package.nix b/pkgs/by-name/go/go-mtpfs/package.nix
index 065dcb736cd1..a1f7dd1a5046 100644
--- a/pkgs/by-name/go/go-mtpfs/package.nix
+++ b/pkgs/by-name/go/go-mtpfs/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-mtpfs";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "hanwen";
     repo = "go-mtpfs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-HVfB8/MImgZZLx4tcrlYOfQjpAdHMHshEaSsd+n758w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UMIoHWLn+Kft1utJAuzmwCpNeDRWAs6EgIbD/SAMYDA=";
   };
 
-  vendorHash = "sha256-OrAEvD2rF0Y0bvCD9TUv/E429lASsvC3uK3qNvbg734=";
+  vendorHash = "sha256-0wf84AZlFp0SxpUqqpwAegxz/z4t6HzFBE/Yy66Dv3I=";
 
   ldflags = [
     "-s"
