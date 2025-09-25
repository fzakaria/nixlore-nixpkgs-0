From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich-cli: 2.2.90 -> 2.2.92
Date: Thu, 25 Sep 2025 01:07:03 +0000
Message-ID: <445919.patch.69579c598aaf@nixpkgs.nixlore.dev>
In-Reply-To: <445919@nixpkgs.nixlore.dev>
References: <445919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445919/commits/69579c598aaf50ffc302f1111d46d4a8d1328af9
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index 4f38aec01161..d812dab74b90 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -12,7 +12,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "immich-cli";
-  version = "2.2.90";
+  version = "2.2.92";
   inherit (immich) src pnpmDeps;
 
   postPatch = ''
