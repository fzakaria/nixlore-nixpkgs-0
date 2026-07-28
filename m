From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bfscripts: fix version
Date: Tue, 28 Jul 2026 22:52:04 +0000
Message-ID: <546858.patch.fc37f5fa9c69@nixpkgs.nixlore.dev>
In-Reply-To: <546858@nixpkgs.nixlore.dev>
References: <546858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546858/commits/fc37f5fa9c69858044e5a93e317dc47fcd437aec
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bf/bfscripts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bf/bfscripts/package.nix b/pkgs/by-name/bf/bfscripts/package.nix
index 669de3c9015f..53330407929b 100644
--- a/pkgs/by-name/bf/bfscripts/package.nix
+++ b/pkgs/by-name/bf/bfscripts/package.nix
@@ -38,7 +38,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "bfscripts";
-  version = "unstable-2025-06-27";
+  version = "3.9.7-1-unstable-2025-06-27";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
