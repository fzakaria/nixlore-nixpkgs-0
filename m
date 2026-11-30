From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook: 26.10.30 -> 26.11.26
Date: Mon, 30 Nov 2026 15:29:02 +0000
Message-ID: <595618.patch.886de4c9fee6@nixpkgs.nixlore.dev>
In-Reply-To: <595618@nixpkgs.nixlore.dev>
References: <595618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595618/commits/886de4c9fee6f1f96c817defcad10e4b4a3774eb
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lockbook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook/package.nix b/pkgs/by-name/lo/lockbook/package.nix
index e609b08a42bc..0900a63432fd 100644
--- a/pkgs/by-name/lo/lockbook/package.nix
+++ b/pkgs/by-name/lo/lockbook/package.nix
@@ -12,16 +12,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook";
-  version = "26.10.30";
+  version = "26.11.26";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-97zEZcZocX/NkeNx1gg9ZDyhKUd0eqZ+NGohAjPccJk=";
+    hash = "sha256-eo0TjFGoW+4894qEwWaT3wYHt+nn8+vk6TUaDwpxOHw=";
   };
 
-  cargoHash = "sha256-8WuXXfFff6+Fu2xeR4QYClHUgXaO6uIZqE+0sTwF+VI=";
+  cargoHash = "sha256-lJRtyUhCM+Q1FN0MeB/vAcoiba75vjlT+DutzvHq15w=";
 
   doCheck = false; # there are no cli tests
   cargoBuildFlags = [
