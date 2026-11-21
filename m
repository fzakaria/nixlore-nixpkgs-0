From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.3.11 -> 3.3.14
Date: Sat, 21 Nov 2026 11:57:24 +0000
Message-ID: <591254.patch.9aedbd83bf1b@nixpkgs.nixlore.dev>
In-Reply-To: <591254@nixpkgs.nixlore.dev>
References: <591254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591254/commits/9aedbd83bf1b00b8f7103712fdf660e6b2b968f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 5f4862cd841a..94fb0904db1d 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.3.11";
+  version = "3.3.14";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-+fpFTu9eZjjyCSFRKK3b6hxxHm5mOR5XZXMXCR1qW5s=";
+    hash = "sha256-OoTgywwxjXojXXd+nCPEi60EolZB9etizCCT1fH7+vs=";
   };
 
   nativeBuildInputs = [
