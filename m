From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asdf-coordinates-schemas: 0.4.0 -> 0.5.0
Date: Wed, 04 Feb 2026 07:46:05 +0000
Message-ID: <486843.patch.7ae3696b2cf8@nixpkgs.nixlore.dev>
In-Reply-To: <486843@nixpkgs.nixlore.dev>
References: <486843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486843/commits/7ae3696b2cf85626db3f06050cbe1fcea9a22312
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asdf-coordinates-schemas/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
index 651e04f17cc9..2acec1125382 100644
--- a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
+++ b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "asdf-coordinates-schemas";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asdf-format";
     repo = "asdf-coordinates-schemas";
     tag = version;
-    hash = "sha256-ZE86W93PzKWdLrI+LNvxzrwMjOTy1fBV2AVJAaFWDMo=";
+    hash = "sha256-gz4SmhPHevcn+40ODcSEdmzlGQFSQaoME64dWCNJKFI=";
   };
 
   build-system = [
