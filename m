From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: 1.0rc-unstable-2025-07-07 -> 1.0-unstable-2025-07-13
Date: Wed, 16 Jul 2025 14:49:24 +0000
Message-ID: <425807.patch.93bbd48a326a@nixpkgs.nixlore.dev>
In-Reply-To: <425807@nixpkgs.nixlore.dev>
References: <425807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425807/commits/93bbd48a326a49bab8dc0e6a7b085cc37c838ada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 6fa741b77a00..da276eb36199 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "1.0rc-unstable-2025-07-07";
+  version = "1.0-unstable-2025-07-13";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "85dcf65231224f34e25b5007b644d8987e33838c";
-    hash = "sha256-ZKPsE3+kkv2xlIHB+TBKp2J5GnKU7BA1+O4Y1Rq4low=";
+    rev = "13a9825c9a84fdbf42d0d4b922f9c2e0920ed19e";
+    hash = "sha256-16QcMsYARA5tXeEtCyV2jsWSRwrcBJBYSxG5YtYMPa4=";
   };
 
   nativeBuildInputs = [
