From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockstarter: fix version
Date: Wed, 29 Jul 2026 02:36:42 +0000
Message-ID: <546928.patch.23c3d53088b8@nixpkgs.nixlore.dev>
In-Reply-To: <546928@nixpkgs.nixlore.dev>
References: <546928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546928/commits/23c3d53088b8772f24413c4767f7c3ca17cafb34
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockstarter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dockstarter/package.nix b/pkgs/by-name/do/dockstarter/package.nix
index 19ad0061378d..cae8fb3ec17f 100644
--- a/pkgs/by-name/do/dockstarter/package.nix
+++ b/pkgs/by-name/do/dockstarter/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "dockstarter";
-  version = "unstable-2022-10-26";
+  version = "0-unstable-2022-10-26";
 
   src = fetchFromGitHub {
     owner = "ghostwriters";
