From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-hookshot: 7.6.0 -> 7.6.1
Date: Thu, 12 Nov 2026 08:48:41 +0000
Message-ID: <587069.patch.66eb8c2a5733@nixpkgs.nixlore.dev>
In-Reply-To: <587069@nixpkgs.nixlore.dev>
References: <587069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587069/commits/66eb8c2a5733433f1116d74f07b29f5b329c6270
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/7.6.1

It also fixes a build failure due to a missing rust dependency.

(cherry picked from commit a79fac063406a850afb71e19b4955be08bd0fd4a)
---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 59f1c118a70b..d62111dae7d2 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -22,20 +22,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-hookshot";
-  version = "7.6.0";
+  version = "7.6.1";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-hookshot";
     tag = finalAttrs.version;
-    hash = "sha256-8kWmVgtw1l1HckfWS4sukQs8KFJced2zTVhKlR/9qP8=";
+    hash = "sha256-IfA7neI5rbFcF0kyzl51ThaFpMYebhcDE267sWi/Ufs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-HOeKyzk+EIPdlVuJ6wbgtWT4YEGv9IQZYSo0L7fH23I=";
+    hash = "sha256-6wgy/Bdex30y9RG3bObboWMe9OSx32YMd8WOFeGpfog=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
