From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libudev-devd: use pname instead of name
Date: Mon, 10 Aug 2026 09:18:21 +0000
Message-ID: <551067.patch.2cccc0186ac8@nixpkgs.nixlore.dev>
In-Reply-To: <551067@nixpkgs.nixlore.dev>
References: <551067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551067/commits/2cccc0186ac8a6611b1007045890fa73503256b5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libudev-devd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libudev-devd/package.nix b/pkgs/by-name/li/libudev-devd/package.nix
index a0a5d232b1c8..114ea3297645 100644
--- a/pkgs/by-name/li/libudev-devd/package.nix
+++ b/pkgs/by-name/li/libudev-devd/package.nix
@@ -10,7 +10,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "libudev-devd";
+  pname = "libudev-devd";
   version = "0.6.0";
 
   src = fetchFromGitHub {
