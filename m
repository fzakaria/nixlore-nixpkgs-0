From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: 2.0.2 -> 1.13.9
Date: Sat, 18 Oct 2025 20:25:58 +0000
Message-ID: <453317.patch.fa2b8c2c9b50@nixpkgs.nixlore.dev>
In-Reply-To: <453317@nixpkgs.nixlore.dev>
References: <453317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453317/commits/fa2b8c2c9b50e4ca2dcec0e748b46d455307ca0b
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
