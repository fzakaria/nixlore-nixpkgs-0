From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apprise: 2.3.0 -> 2.4.0
Date: Tue, 08 Dec 2026 21:22:56 +0000
Message-ID: <599574.patch.839a11527e84@nixpkgs.nixlore.dev>
In-Reply-To: <599574@nixpkgs.nixlore.dev>
References: <599574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599574/commits/839a11527e8485255fb7636cb5428d48410db289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apprise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index bced335f65ef..ef165c395eb4 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apprise";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-NZs3Mgy3zRaaV6R1NGv+rM21B0swfGq6o697YnkLG1I=";
+    hash = "sha256-lyEW2MpnRRKy5UCK0tOSANiH203VhhxxHwzMorokMFs=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
