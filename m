From: "Zahid Kizmaz" <tech@zahid.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore(update): bump hyprsunset to 0.3.2
Date: Wed, 13 Aug 2025 19:24:26 +0000
Message-ID: <433461.patch.45c1c83a79cb@nixpkgs.nixlore.dev>
In-Reply-To: <433461@nixpkgs.nixlore.dev>
References: <433461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433461/commits/45c1c83a79cbb1c3cbcce0b25fb4cba79b5eec6a
X-GitHub-Login: zahidkizmaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprsunset/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprsunset/package.nix b/pkgs/by-name/hy/hyprsunset/package.nix
index a8627aaef71e..006ef474ff48 100644
--- a/pkgs/by-name/hy/hyprsunset/package.nix
+++ b/pkgs/by-name/hy/hyprsunset/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyprsunset";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprsunset";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ctk7zophp8obM/u9S2c8a6nOWV+VeIzq6ma+dI5BE3s=";
+    hash = "sha256-eYLtZJayWWbKBC3u/gvDSqVyffuD+egryr7zPWRAeyY=";
   };
 
   postPatch = ''
