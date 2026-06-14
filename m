From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openslide: 1.4.3 -> 1.4.6
Date: Sun, 14 Jun 2026 11:52:53 +0000
Message-ID: <531632.patch.b55fad695e03@nixpkgs.nixlore.dev>
In-Reply-To: <531632@nixpkgs.nixlore.dev>
References: <531632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531632/commits/b55fad695e03f146f89fc7c200e70ccf5b13933a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openslide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openslide/default.nix b/pkgs/development/python-modules/openslide/default.nix
index 663c1d30df26..72a60b005b7d 100644
--- a/pkgs/development/python-modules/openslide/default.nix
+++ b/pkgs/development/python-modules/openslide/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "openslide";
-  version = "1.4.3";
+  version = "1.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openslide";
     repo = "openslide-python";
     tag = "v${version}";
-    hash = "sha256-v8JrZdDwZPtnWYOmvJXbq22k6/MQqMzWweD86Eof0e4=";
+    hash = "sha256-uo1jcfxbx9v9vNQGnzAhO4N/QKQycMh5y4ICWstnZA0=";
   };
 
   postPatch = ''
