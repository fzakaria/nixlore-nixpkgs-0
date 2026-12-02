From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nengo-gui: rename propagatedBuildInputs to dependencies
Date: Wed, 02 Dec 2026 10:20:19 +0000
Message-ID: <596543.patch.ad43e8525701@nixpkgs.nixlore.dev>
In-Reply-To: <596543@nixpkgs.nixlore.dev>
References: <596543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596543/commits/ad43e8525701d037b5838b53b881e96c834896ee
X-GitHub-Login: ShowhyT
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
