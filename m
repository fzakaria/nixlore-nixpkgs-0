From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.4.15 -> 3.4.18
Date: Thu, 12 Nov 2026 16:37:02 +0000
Message-ID: <587266.patch.fdb2a71a5309@nixpkgs.nixlore.dev>
In-Reply-To: <587266@nixpkgs.nixlore.dev>
References: <587266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587266/commits/fdb2a71a5309463d1ae2bf0c5396d13dd919a3e5
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable switched to a higher minor version (nixos-unstable currently
uses 3.5.2).

https://github.com/AcademySoftwareFoundation/openexr/releases/v3.4.16
https://github.com/AcademySoftwareFoundation/openexr/releases/v3.4.17
https://github.com/AcademySoftwareFoundation/openexr/releases/v3.4.18

Not-cherry-picked-because: unstable increased minor version and skipped these patch versions
---
 pkgs/development/libraries/openexr/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index e04f98add95b..cf0b60980a4a 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.4.15";
+  version = "3.4.18";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-Z2o2ooDqAof5rnR5lX3RfWnklyD/c98HuwWF6uZA+78=";
+    hash = "sha256-nROK7YE6lK3JSGExB05y9MBdeQZAjv+E+SS2iC3YQ1M=";
   };
 
   outputs = [
