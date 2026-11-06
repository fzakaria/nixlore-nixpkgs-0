From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygobject3: use `python3Packages` as update script attr
Date: Fri, 06 Nov 2026 17:10:02 +0000
Message-ID: <584091.patch.7903a73a08e8@nixpkgs.nixlore.dev>
In-Reply-To: <584091@nixpkgs.nixlore.dev>
References: <584091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584091/commits/7903a73a08e81fedba17f819f36e3af6a799928f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More common these days and consistent with the Python contributing
guidelines [1].

[1] https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines
---
 pkgs/development/python-modules/pygobject/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 7dfe6fbd6856..9b07757a6da3 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -75,7 +75,7 @@ buildPythonPackage rec {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "pygobject";
-      attrPath = "python3.pkgs.pygobject3";
+      attrPath = "python3Packages.pygobject3";
       versionPolicy = "odd-unstable";
     };
   };
