From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-bgrt-plymouth: set pname
Date: Sun, 01 Feb 2026 01:21:31 +0000
Message-ID: <485793.patch.e6a0ed1936c4@nixpkgs.nixlore.dev>
In-Reply-To: <485793@nixpkgs.nixlore.dev>
References: <485793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485793/commits/e6a0ed1936c47955d14615d740b8de64776d4155
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix b/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
index c6e18d3cabcc..cb7af1e6764f 100644
--- a/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
+++ b/pkgs/by-name/ni/nixos-bgrt-plymouth/package.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation {
-  name = "nixos-bgrt-plymouth";
+  pname = "nixos-bgrt-plymouth";
   version = "0-unstable-2024-10-25";
 
   src = fetchFromGitHub {
