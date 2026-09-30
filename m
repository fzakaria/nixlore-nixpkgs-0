From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] soapyuhd: fix meta.homepage
Date: Wed, 30 Sep 2026 17:40:40 +0000
Message-ID: <568744.patch.e9f3950f1dae@nixpkgs.nixlore.dev>
In-Reply-To: <568744@nixpkgs.nixlore.dev>
References: <568744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568744/commits/e9f3950f1dae491a8faa7b17954b11fb5e4db357
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyuhd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index 69a75225b218..bd9ec6b16424 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://github.com/pothosware/SoapyAirspy";
+    homepage = "https://github.com/pothosware/SoapyUHD";
     description = "SoapySDR plugin for UHD devices";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ markuskowa ];
