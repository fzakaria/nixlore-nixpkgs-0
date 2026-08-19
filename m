From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-mozc: 2.30.5544.102 -> fcitx-mozc-2.17.2102.102.1
Date: Wed, 19 Aug 2026 23:50:33 +0000
Message-ID: <554523.patch.0ea3ff435d38@nixpkgs.nixlore.dev>
In-Reply-To: <554523@nixpkgs.nixlore.dev>
References: <554523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554523/commits/0ea3ff435d38b82830e757483a1b2145c77f7e44
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mozc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 13ef1ba8f034..b56fcb32e3e8 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -16,7 +16,7 @@
 
 buildBazelPackage {
   pname = "fcitx5-mozc";
-  version = "2.30.5544.102"; # make sure to update protobuf if needed
+  version = "fcitx-mozc-2.17.2102.102.1"; # make sure to update protobuf if needed
 
   src = fetchFromGitHub {
     owner = "fcitx";
