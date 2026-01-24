From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clashmi: 1.0.16.204 -> 1.0.17.300
Date: Sat, 24 Jan 2026 19:52:34 +0000
Message-ID: <483448.patch.28fbf3bf1ce0@nixpkgs.nixlore.dev>
In-Reply-To: <483448@nixpkgs.nixlore.dev>
References: <483448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483448/commits/28fbf3bf1ce00c6adbd9fea99dea96588f912080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clashmi/package.nix b/pkgs/by-name/cl/clashmi/package.nix
index dfb5d0a28d68..deca35dbf5a7 100644
--- a/pkgs/by-name/cl/clashmi/package.nix
+++ b/pkgs/by-name/cl/clashmi/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clashmi";
-  version = "1.0.16.204";
+  version = "1.0.17.300";
 
   src = fetchurl {
     url = "https://github.com/KaringX/clashmi/releases/download/v${finalAttrs.version}/clashmi_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-IOCrk4dl9BYf8rzhgXmRAaFP4pzsJMx6i2zTg/NpOCQ=";
+    hash = "sha256-jsWDBIFKoainN8zu9kgFmaPpZXaZZbe8MQ1i/ICpNP4=";
   };
 
   nativeBuildInputs = [
