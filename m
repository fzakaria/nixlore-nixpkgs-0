From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] satdump: 2.0.0-unstable-2026-08-17 -> 1.2.2-winxp
Date: Mon, 21 Sep 2026 11:35:27 +0000
Message-ID: <565510.patch.7939c60032e1@nixpkgs.nixlore.dev>
In-Reply-To: <565510@nixpkgs.nixlore.dev>
References: <565510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565510/commits/7939c60032e167e20e5650d5e0009f3aa2ec43ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satdump/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
index 6572579ee01e..edefe7a055d8 100644
--- a/pkgs/by-name/sa/satdump/package.nix
+++ b/pkgs/by-name/sa/satdump/package.nix
@@ -47,7 +47,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "satdump";
-  version = "2.0.0-unstable-2026-08-17";
+  version = "1.2.2-winxp";
 
   src = fetchFromGitHub {
     owner = "SatDump";
