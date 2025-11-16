From: "sdaqo" <sdaqo.dev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvisio2svg: fix build
Date: Sun, 16 Nov 2025 21:38:15 +0000
Message-ID: <462387.patch.7cdfea2ef2e1@nixpkgs.nixlore.dev>
In-Reply-To: <462387@nixpkgs.nixlore.dev>
References: <462387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462387/commits/7cdfea2ef2e10804f03a481bd7171efc0c7fe5d6
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio2svg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libvisio2svg/package.nix b/pkgs/by-name/li/libvisio2svg/package.nix
index b82a14cc5319..fc67b501aebf 100644
--- a/pkgs/by-name/li/libvisio2svg/package.nix
+++ b/pkgs/by-name/li/libvisio2svg/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     # file RPATH_CHANGE could not write new RPATH
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = with lib; {
