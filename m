From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dom-toml: 2.3.0 -> 2.4.0b1
Date: Mon, 03 Aug 2026 05:48:19 +0000
Message-ID: <548687.patch.31a88483f102@nixpkgs.nixlore.dev>
In-Reply-To: <548687@nixpkgs.nixlore.dev>
References: <548687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548687/commits/31a88483f102887373057c77b8c353596b33d832
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dom-toml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index ab9406d6c45a..a3d9aec8044c 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "dom-toml";
-  version = "2.3.0";
+  version = "2.4.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domdfcoding";
     repo = "dom_toml";
     tag = "v${version}";
-    hash = "sha256-ukRnQecbgZBdTHhyEBIoHUwGTwQVJxo+u7Dqg4Kjvsw=";
+    hash = "sha256-T6AEof0whW+ncICvOcumGhU1UVqIGHOnHHV5wKRyuOI=";
   };
 
   build-system = [ flit-core ];
