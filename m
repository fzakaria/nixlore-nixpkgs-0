From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.23.1.1 -> 0.23.1.2
Date: Mon, 07 Dec 2026 12:16:21 +0000
Message-ID: <598735.patch.0146a91530be@nixpkgs.nixlore.dev>
In-Reply-To: <598735@nixpkgs.nixlore.dev>
References: <598735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598735/commits/0146a91530bea1ac97a3a03935e93ec1b60b0e62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61568ad2edc984cab340305241d7787016de71b8)
---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index f3e48bb29316..70a9b02ee8d6 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -20,14 +20,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
-  version = "0.23.1.1";
+  version = "0.23.1.2";
 
   src = fetchFromGitHub {
     owner = "zabbly";
     repo = "incus-ui-canonical";
     # only use tags prefixed by incus- they are the tested fork versions
     tag = "incus-${finalAttrs.version}";
-    hash = "sha256-UCufz4ELS/tBhShYMilBhCM5k8unqolhc0XLiSP0+rw=";
+    hash = "sha256-fcKgsunYytjVEpwrS1twzLDfvuzpVKqc7CU3qS9ZKAc=";
   };
 
   offlineCache = fetchYarnDeps {
