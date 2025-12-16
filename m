From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/50] python3Packages.simple-salesforce: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:22 +0000
Message-ID: <471221.patch.6bcbc94256e8@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/6bcbc94256e8830c607d746b02769157c932431d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simple-salesforce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
index c1fbf5107e25..9dc65fd83eab 100644
--- a/pkgs/development/python-modules/simple-salesforce/default.nix
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "simple-salesforce";
     repo = "simple-salesforce";
     tag = "v${version}";
-    hash = "sha256-nrfIyXftS2X2HuuLFRZpWLz/IbRasqUzv+r/HvhxfAw=";
+    hash = "sha256-Obr65WB8ARsJtFTtH9PsHUW/z09x2MjJWy5Fd2AJ9is=";
   };
 
   nativeBuildInputs = [ setuptools ];
