From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] soapybladerf: use modern src attributes
Date: Sat, 31 Oct 2026 12:31:31 +0000
Message-ID: <581390.patch.f60a4982ac14@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/f60a4982ac14253fba09e93f9de3bf21f10014d7
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapybladerf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 316a6748b6c2..5d6240eed692 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyBladeRF";
-    rev = "soapy-bladerf-${finalAttrs.version}";
-    sha256 = "sha256-lhTiu+iCdlLTY5ceND+F8HzKf2K9afuTi3cme6nGEMo=";
+    tag = "soapy-bladerf-${finalAttrs.version}";
+    hash = "sha256-lhTiu+iCdlLTY5ceND+F8HzKf2K9afuTi3cme6nGEMo=";
   };
 
   patches = [
