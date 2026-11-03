From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mokutil: 0.7.2 -> 0.7.3
Date: Tue, 03 Nov 2026 03:32:19 +0000
Message-ID: <582531.patch.43815c4f5864@nixpkgs.nixlore.dev>
In-Reply-To: <582531@nixpkgs.nixlore.dev>
References: <582531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582531/commits/43815c4f5864ce4c35b6e206dc02ffc72a51fc2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mokutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mokutil/package.nix b/pkgs/by-name/mo/mokutil/package.nix
index 01cb3485884d..03bbba8e247c 100644
--- a/pkgs/by-name/mo/mokutil/package.nix
+++ b/pkgs/by-name/mo/mokutil/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mokutil";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "lcp";
     repo = "mokutil";
     rev = finalAttrs.version;
-    sha256 = "sha256-DO3S1O0AKoI8gssnUyBTRj5lDNs6hhisc/5dTIqmbzM=";
+    sha256 = "sha256-1UNIy1zw3H2FPU1qAb1hn08TQ+EkMeR4wMbicXnsU2A=";
   };
 
   nativeBuildInputs = [
