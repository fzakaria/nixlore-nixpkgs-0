From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.0.1 -> 2.0.2
Date: Sun, 28 Sep 2025 20:41:55 +0000
Message-ID: <447002.patch.8f74736c17b0@nixpkgs.nixlore.dev>
In-Reply-To: <447002@nixpkgs.nixlore.dev>
References: <447002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447002/commits/8f74736c17b0d8f13ecb05d1d40bf60084797073
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index e27f08bd0a80..e4ff233e07da 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -14,13 +14,13 @@
 }:
 
 let
-  version = "2.0.1";
+  version = "2.0.2";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "liske";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-QxjziDlkbTxAVd3qA8u4+JT8NWJxBMVAp7G5Zma9d10=";
+    hash = "sha256-ghl2EVSum8KOh9wpFkrLGeIii2cj0a2+yOa48/JwFRk=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
