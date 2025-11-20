From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h: 1.1.0 -> 1.1.1
Date: Thu, 20 Nov 2025 09:58:59 +0000
Message-ID: <463427.patch.f917ed4220cc@nixpkgs.nixlore.dev>
In-Reply-To: <463427@nixpkgs.nixlore.dev>
References: <463427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463427/commits/f917ed4220cc51a4a2648e229c07ef2f8575ebc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h/h/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/h/h/package.nix b/pkgs/by-name/h/h/package.nix
index 03412183dbcd..f31e59358489 100644
--- a/pkgs/by-name/h/h/package.nix
+++ b/pkgs/by-name/h/h/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "h";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "zimbatm";
     repo = "h";
     rev = "v${version}";
-    hash = "sha256-4rhol8a+OMX2+MxFPEM1WzM/70C7sye8jw4pg7CujRo=";
+    hash = "sha256-Iv+BqM6AF7wD5yyFSvA5pkG2yfQrNp6aBFV1OCUom5c=";
   };
 
   buildInputs = [ ruby ];
