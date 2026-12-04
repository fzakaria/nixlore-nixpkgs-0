From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.hid-fanatecff: 0.2.3 -> 0.3.0
Date: Fri, 04 Dec 2026 23:23:59 +0000
Message-ID: <597714.patch.bade2d14c4bb@nixpkgs.nixlore.dev>
In-Reply-To: <597714@nixpkgs.nixlore.dev>
References: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714/commits/bade2d14c4bb1fe80b0cee3a7790370dd20c7056
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-fanatecff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index d368e6954102..eaac49e70b4d 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "gotzl";
     repo = "hid-fanatecff";
     tag = finalAttrs.version;
-    hash = "sha256-lJ+Pn1OLgZK+T1dsV1mwzAwJJgsouFFwDH7bFUD1SGI=";
+    hash = "sha256-J8ZCwP8L+Vfpi8UMGhu/pNHmPRbJUxbBUGhHIC3Aw5E=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
