From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.0.2 -> 1.13.9
Date: Sun, 12 Oct 2025 18:57:51 +0000
Message-ID: <451433.patch.36c92eeba7e7@nixpkgs.nixlore.dev>
In-Reply-To: <451433@nixpkgs.nixlore.dev>
References: <451433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451433/commits/36c92eeba7e771f416c60d7b007f0e636eacf6f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifstate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index e4ff233e07da..3036445f4559 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -14,13 +14,13 @@
 }:
 
 let
-  version = "2.0.2";
+  version = "1.13.9";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "liske";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-ghl2EVSum8KOh9wpFkrLGeIii2cj0a2+yOa48/JwFRk=";
+    hash = "sha256-sIGuA9Dsl95OECna6/E4oYgH6L8mCUuM1te7n5XRxlM=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
