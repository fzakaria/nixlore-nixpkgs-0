From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuya-device-sharing-sdk: modernize
Date: Sat, 06 Sep 2025 22:39:31 +0000
Message-ID: <440779.patch.9cc1c7b7ef27@nixpkgs.nixlore.dev>
In-Reply-To: <440779@nixpkgs.nixlore.dev>
References: <440779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440779/commits/9cc1c7b7ef27f67abac34d1c385d54af5c0df909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tuya-device-sharing-sdk/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
index 71d4e75cbca4..733d0adffe24 100644
--- a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
@@ -12,8 +12,8 @@ let
   version = "0.2.4";
 in
 buildPythonPackage {
-  format = "setuptools";
   inherit pname version;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
