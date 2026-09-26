From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycaption: 2.3.9 -> 2.3.10
Date: Sat, 26 Sep 2026 10:24:14 +0000
Message-ID: <567136.patch.f2e66a13d999@nixpkgs.nixlore.dev>
In-Reply-To: <567136@nixpkgs.nixlore.dev>
References: <567136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567136/commits/f2e66a13d9995758d2abf04e008237a82febb215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycaption/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index baeae6b7d458..5b0ddff89778 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycaption";
-  version = "2.3.9";
+  version = "2.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbs";
     repo = "pycaption";
     tag = finalAttrs.version;
-    hash = "sha256-qqWL9l4UITw6uPXuo9fhr0GdTVv2AIMr+Lxfm8OctNc=";
+    hash = "sha256-my+xqXz9oli/DgrJLrMrNBEDkA8DMvXINym5rfHUUAM=";
   };
 
   build-system = [ setuptools ];
