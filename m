From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.4.1 -> 2.4.2
Date: Sat, 29 Aug 2026 02:43:26 +0000
Message-ID: <557589.patch.fdc62f1f565e@nixpkgs.nixlore.dev>
In-Reply-To: <557589@nixpkgs.nixlore.dev>
References: <557589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557589/commits/fdc62f1f565e1c4fb0e2af638efba0ad27f6899b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 3af27b81f119..cd5238a4f09e 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -14,12 +14,12 @@
 }:
 
 let
-  version = "2.4.1";
+  version = "2.4.2";
   src = fetchFromCodeberg {
     owner = "routerkit";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-/kibcWSGg7AqkjvQAzhSs+aoRHE/YoYhTqVjw4NWNgA=";
+    hash = "sha256-CcqIVdqyPdTVdhyCpKpbmjYeutidpnYCVtDoZkuq4c4=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
