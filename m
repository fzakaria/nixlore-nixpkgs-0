From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] dt-schema: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:36 +0000
Message-ID: <479981.patch.dfd8ed0e5894@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/dfd8ed0e58948ae9290de5aa50e991aee9ffebfc
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt-schema/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/dt/dt-schema/package.nix b/pkgs/by-name/dt/dt-schema/package.nix
index 098f74517f05..446e47f7b9ef 100644
--- a/pkgs/by-name/dt/dt-schema/package.nix
+++ b/pkgs/by-name/dt/dt-schema/package.nix
@@ -10,7 +10,6 @@ let
       # see https://github.com/devicetree-org/dt-schema/issues/108
       jsonschema = super.jsonschema.overridePythonAttrs (old: rec {
         version = "4.17.3";
-        disabled = self.pythonOlder "3.7";
 
         src = old.src.override {
           inherit version;
