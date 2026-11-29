From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust-physicalmodeling: 2.88.0 -> 2.95.5
Date: Sun, 29 Nov 2026 01:52:46 +0000
Message-ID: <594837.patch.36233dc3bc3b@nixpkgs.nixlore.dev>
In-Reply-To: <594837@nixpkgs.nixlore.dev>
References: <594837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594837/commits/36233dc3bc3b678f220608a21d410f0a13ff7efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust-physicalmodeling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust-physicalmodeling/package.nix b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
index 7c37b8a697b4..ce670b3ef4d0 100644
--- a/pkgs/by-name/fa/faust-physicalmodeling/package.nix
+++ b/pkgs/by-name/fa/faust-physicalmodeling/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "faust-physicalmodeling";
-  version = "2.88.0";
+  version = "2.95.5";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     rev = finalAttrs.version;
-    sha256 = "sha256-UdMvmcuMYcsP9G9AAlv0OmO6XRbPFNQLCqsf0q/BU4w=";
+    sha256 = "sha256-3smq++htZQMBy7jObIaB9JZ7qrYP/7YOr6FmxUtevxQ=";
   };
 
   nativeBuildInputs = [
