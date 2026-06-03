From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.asyncio-rlock: use SRI hash format
Date: Wed, 03 Jun 2026 14:55:07 +0000
Message-ID: <527600.patch.836d619e6c0a@nixpkgs.nixlore.dev>
In-Reply-To: <527600@nixpkgs.nixlore.dev>
References: <527600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527600/commits/836d619e6c0aaf32536f89517afed1f1c5458cdf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncio-rlock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncio-rlock/default.nix b/pkgs/development/python-modules/asyncio-rlock/default.nix
index 302e4a4d91c0..f6631ac56873 100644
--- a/pkgs/development/python-modules/asyncio-rlock/default.nix
+++ b/pkgs/development/python-modules/asyncio-rlock/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "asyncio_rlock";
     inherit (finalAttrs) version;
-    sha256 = "7e29824331619873e10d5d99dcc46d7b8f196c4a11b203f4eeccc0c091039d43";
+    hash = "sha256-fimCQzFhmHPhDV2Z3MRte48ZbEoRsgP07szAwJEDnUM=";
   };
 
   build-system = [ setuptools ];
