From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nengo-gui: rename propagatedBuildInputs to dependencies
Date: Sun, 06 Dec 2026 17:28:50 +0000
Message-ID: <598381.patch.ad43e8525701@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/ad43e8525701d037b5838b53b881e96c834896ee
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nengo-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index 466ceee7e438..edb7a7635496 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -18,7 +18,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
 
   build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = with python3Packages; [ nengo ];
+  dependencies = with python3Packages; [ nengo ];
 
   # checks req missing:
   #   pyimgur
