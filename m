From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 160.0.1-1 -> 161.0.1-1
Date: Thu, 03 Dec 2026 14:02:02 +0000
Message-ID: <597066.patch.92642d2ebf30@nixpkgs.nixlore.dev>
In-Reply-To: <597066@nixpkgs.nixlore.dev>
References: <597066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597066/commits/92642d2ebf30272994dc660b420971a03a03188b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 828979bfb2a095c4af3e984dee6ff8fdc0cb01c7)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 5ec5dded23bc..db21d7878e76 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "160.0.1-1";
+  version = "161.0.1-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-B6tPxz9AF2SJDrXIfde1gVx3g7HHN46nicoTMNNiIJs=";
-        aarch64-linux = "sha256-VImbbVjZvHnRo/kr8+D64/mvlk4lazaiAcs2Nm0Vggo=";
+        x86_64-linux = "sha256-ZKt7rjbU7QocI7lv5DNLQqvnu8BXM4mKpYIvleteXtY=";
+        aarch64-linux = "sha256-jic+Gc3WzhtL9fSHwdmPTChU5z2ln/bN0M9MsxKZlFI=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
