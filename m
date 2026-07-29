From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dialogbox: fix version
Date: Wed, 29 Jul 2026 02:08:51 +0000
Message-ID: <546920.patch.8d46f560463f@nixpkgs.nixlore.dev>
In-Reply-To: <546920@nixpkgs.nixlore.dev>
References: <546920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546920/commits/8d46f560463f9b91a967e4e11bc90aed093de6d8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dialogbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dialogbox/package.nix b/pkgs/by-name/di/dialogbox/package.nix
index da09653201f1..3cd6c7d0caac 100644
--- a/pkgs/by-name/di/dialogbox/package.nix
+++ b/pkgs/by-name/di/dialogbox/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "dialogbox";
-  version = "1.0+unstable=2020-11-16";
+  version = "1.0-unstable-2020-11-16";
 
   src = fetchFromGitHub {
     owner = "martynets";
