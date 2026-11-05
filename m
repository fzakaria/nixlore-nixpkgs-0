From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indicator-sound-switcher: 2.3.10.1 -> 2.4.0.0
Date: Thu, 05 Nov 2026 04:17:47 +0000
Message-ID: <583456.patch.57d51047654b@nixpkgs.nixlore.dev>
In-Reply-To: <583456@nixpkgs.nixlore.dev>
References: <583456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583456/commits/57d51047654b46b2e87b380a356f1af887a749ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/indicator-sound-switcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/indicator-sound-switcher/package.nix b/pkgs/by-name/in/indicator-sound-switcher/package.nix
index ac2f4b510256..53e6f78d8521 100644
--- a/pkgs/by-name/in/indicator-sound-switcher/package.nix
+++ b/pkgs/by-name/in/indicator-sound-switcher/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "indicator-sound-switcher";
-  version = "2.3.10.1";
+  version = "2.4.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "yktoo";
     repo = "indicator-sound-switcher";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-Benhlhz81EgL6+pmjzyruKBOS6O7ce5PPmIIzk2Zong=";
+    sha256 = "sha256-7S9UDiP2NQe6294nMe1rp242ZY9zI4//ia97If9mjzk=";
   };
 
   postPatch = ''
