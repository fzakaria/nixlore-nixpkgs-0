From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skidl: 2.2.1 -> 2.2.3
Date: Fri, 28 Aug 2026 08:07:30 +0000
Message-ID: <557295.patch.7b6edd5f7d60@nixpkgs.nixlore.dev>
In-Reply-To: <557295@nixpkgs.nixlore.dev>
References: <557295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557295/commits/7b6edd5f7d60ad2b828bcf9e49ecb8926ddba7c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skidl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
index bc4a528b6297..f89cf8ca94af 100644
--- a/pkgs/development/python-modules/skidl/default.nix
+++ b/pkgs/development/python-modules/skidl/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage rec {
   pname = "skidl";
-  version = "2.2.1";
+  version = "2.2.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "devbisme";
     repo = "skidl";
     tag = "v${version}";
-    sha256 = "sha256-7rauFhaLXyZ5SGtEF7qoAbrj/VgP4qpl+BWUeERefb4=";
+    sha256 = "sha256-LMpimNkEPl/V4OQhJ8hFji5Xy1umhEXAWIELup4U8II=";
   };
 
   propagatedBuildInputs = [
