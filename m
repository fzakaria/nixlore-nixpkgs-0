From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pike: use tag
Date: Tue, 22 Jul 2025 06:23:02 +0000
Message-ID: <427351.patch.22bfcc9570a7@nixpkgs.nixlore.dev>
In-Reply-To: <427351@nixpkgs.nixlore.dev>
References: <427351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427351/commits/22bfcc9570a70877cfbafc38c6cba2e20356c3ca
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pike/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
index 421d5f95a840..ea06e6a0d499 100644
--- a/pkgs/by-name/pi/pike/package.nix
+++ b/pkgs/by-name/pi/pike/package.nix
@@ -120,12 +120,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pike";
-  version = "v8.0.2020";
+  version = "8.0.2020";
 
   src = fetchFromGitHub {
     owner = "pikelang";
     repo = "Pike";
-    rev = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VHfMfICtvCHdFTIjiYw9tR5g9KycR7jqdg3wT+T37mA=";
   };
 
