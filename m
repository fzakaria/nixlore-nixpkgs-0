From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sdbus: 0.14.2 -> 0.14.3
Date: Sun, 30 Aug 2026 09:28:34 +0000
Message-ID: <557948.patch.da954add8b10@nixpkgs.nixlore.dev>
In-Reply-To: <557948@nixpkgs.nixlore.dev>
References: <557948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557948/commits/da954add8b106f044467732af7fbb1edabf91cfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sdbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sdbus/default.nix b/pkgs/development/python-modules/sdbus/default.nix
index f5f9b193c265..61cd1b7b08dd 100644
--- a/pkgs/development/python-modules/sdbus/default.nix
+++ b/pkgs/development/python-modules/sdbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sdbus";
-  version = "0.14.2";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-sdbus";
     repo = "python-sdbus";
     tag = finalAttrs.version;
-    hash = "sha256-vRz7RTSI5QjI48YnaC20mbOKl6+yXk/TrFicQ0MDR9Q=";
+    hash = "sha256-oITFtQg97JFyyBgsYlm4KmKhcDxdkedVbdVn0HBuDBA=";
   };
 
   build-system = [ setuptools ];
