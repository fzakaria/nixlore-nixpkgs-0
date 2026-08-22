From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomecast: fix version
Date: Sat, 22 Aug 2026 23:45:34 +0000
Message-ID: <555547.patch.bbfc6015f8c0@nixpkgs.nixlore.dev>
In-Reply-To: <555547@nixpkgs.nixlore.dev>
References: <555547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555547/commits/bbfc6015f8c0cad2f74da6ad8528fc46d32bf5fb
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnomecast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
index 52c4764a50fe..ec5ac168e74a 100644
--- a/pkgs/by-name/gn/gnomecast/package.nix
+++ b/pkgs/by-name/gn/gnomecast/package.nix
@@ -12,7 +12,7 @@
 with python3Packages;
 buildPythonApplication {
   pname = "gnomecast";
-  version = "unstable-2022-04-23";
+  version = "1.9.11-unstable-2022-04-23";
   format = "setuptools";
 
   src = fetchFromGitHub {
