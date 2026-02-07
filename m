From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bhopengraph: 1.3.0 -> 1.3.1
Date: Sat, 07 Feb 2026 13:00:54 +0000
Message-ID: <487957.patch.379ca75b0c67@nixpkgs.nixlore.dev>
In-Reply-To: <487957@nixpkgs.nixlore.dev>
References: <487957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487957/commits/379ca75b0c679076fc4e1e4b0a7692513580a1d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bhopengraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bhopengraph/default.nix b/pkgs/development/python-modules/bhopengraph/default.nix
index 1a35ed31cd92..1bf15c4be2ff 100644
--- a/pkgs/development/python-modules/bhopengraph/default.nix
+++ b/pkgs/development/python-modules/bhopengraph/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "bhopengraph";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = "bhopengraph";
     tag = "v${version}";
-    hash = "sha256-rpJZhABYsiv3uZdb6zLEYGYMOv8Gyd6kZ9k0d9Ob1FQ=";
+    hash = "sha256-pT+xdcxFLQUrXpZxS0gmXjyhtR1jqDsBAPHgEhxX2R8=";
   };
 
   build-system = [ poetry-core ];
