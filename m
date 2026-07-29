From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] culvert: fix version
Date: Wed, 29 Jul 2026 00:45:52 +0000
Message-ID: <546895.patch.59c7b7dc88b7@nixpkgs.nixlore.dev>
In-Reply-To: <546895@nixpkgs.nixlore.dev>
References: <546895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546895/commits/59c7b7dc88b746d06a85f688d179b8edfd752a48
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/culvert/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/culvert/package.nix b/pkgs/by-name/cu/culvert/package.nix
index 4a3a2c833b20..3413c0b59fe2 100644
--- a/pkgs/by-name/cu/culvert/package.nix
+++ b/pkgs/by-name/cu/culvert/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "culvert";
-  version = "0.4.0.unstable-2024-10-17";
+  version = "0.4.0-unstable-2024-10-18";
 
   src = fetchFromGitHub {
     owner = "amboar";
