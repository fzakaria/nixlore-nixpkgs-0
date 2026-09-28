From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] python3Packages.paypalrestsdk: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:26 +0000
Message-ID: <568021.patch.80f88458f45c@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/80f88458f45cf6e19cd7dc394a1967107362688e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paypalrestsdk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paypalrestsdk/default.nix b/pkgs/development/python-modules/paypalrestsdk/default.nix
index 0f475f943f38..d6085b06cd93 100644
--- a/pkgs/development/python-modules/paypalrestsdk/default.nix
+++ b/pkgs/development/python-modules/paypalrestsdk/default.nix
@@ -35,7 +35,8 @@ buildPythonPackage rec {
     description = "Python APIs to create, process and manage payment";
     homepage = "https://github.com/paypal/PayPal-Python-SDK";
     changelog = "https://github.com/paypal/PayPal-Python-SDK/blob/master/CHANGELOG.md";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "paypalSdk";
       fullName = "PayPal SDK License";
       url = "https://github.com/paypal/PayPal-Python-SDK/blob/master/LICENSE";
     };
