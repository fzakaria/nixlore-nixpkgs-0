From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2026-10-21 -> 0-unstable-2026-12-04
Date: Sun, 06 Dec 2026 20:35:39 +0000
Message-ID: <598449.patch.8eb21ca8ffa2@nixpkgs.nixlore.dev>
In-Reply-To: <598449@nixpkgs.nixlore.dev>
References: <598449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598449/commits/8eb21ca8ffa27b3f9a42de945b0651b1bcd390ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index dc6afac1fad2..ebc2c95e2df0 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2026-10-21";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "4f4267fb140d1e8b91c9bce55cee2f809e8840dd";
-    hash = "sha256-O+37V+/3kmnkpOM2nMznpyBALoBg6fn6XLKMi2NS/hI=";
+    rev = "d911e04ae5514dc526e6f45db140f55134d9de14";
+    hash = "sha256-dM6c01zkohel1Hlx5GxxxnE890SIKYE7rVZmfbpmppE=";
   };
 
   vendorHash = "sha256-Ejw5f5ulEcLHm4WYKatwA7FZ9lfdqZTOE3SdkaK6jYE=";
