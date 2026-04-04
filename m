From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multivnc: fix semver
Date: Sat, 04 Apr 2026 00:11:26 +0000
Message-ID: <506445.patch.839a72923371@nixpkgs.nixlore.dev>
In-Reply-To: <506445@nixpkgs.nixlore.dev>
References: <506445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506445/commits/839a72923371688b2fa01ca2a9a0a8d82bb647a0
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package was incorrectly set at 2.8.1 while it was actually android-2.1.8

the correct version at this commit is 0.6.0:
https://github.com/bk138/multivnc/blob/89225243412f43ba2903ffeda98af7fe1f8f4975/CMakeLists.txt#L3-L4
---
 pkgs/by-name/mu/multivnc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
index fd2da3a2cafb..eab618c1bae0 100644
--- a/pkgs/by-name/mu/multivnc/package.nix
+++ b/pkgs/by-name/mu/multivnc/package.nix
@@ -40,7 +40,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "MultiVNC";
-  version = "2.8.1";
+  version = "0.6.0-2024-10-20";
 
   src = fetchFromGitHub {
     owner = "bk138";
