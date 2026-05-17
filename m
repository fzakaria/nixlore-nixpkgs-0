From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomlc17: 20260501 -> 20260515
Date: Sun, 17 May 2026 10:47:32 +0000
Message-ID: <521217.patch.dbcde96a335f@nixpkgs.nixlore.dev>
In-Reply-To: <521217@nixpkgs.nixlore.dev>
References: <521217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521217/commits/dbcde96a335f7c266a91dda97ea1616dea99bbff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlc17/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
index e0496b230874..268b80531dd9 100644
--- a/pkgs/by-name/to/tomlc17/package.nix
+++ b/pkgs/by-name/to/tomlc17/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tomlc17";
-  version = "20260501";
+  version = "20260515";
 
   src = fetchFromGitHub {
     owner = "cktan";
     repo = "tomlc17";
     tag = "R${finalAttrs.version}";
-    hash = "sha256-7LThGIHC9xXLAksNkm6uJm15mt2IGEnDHEnmBm/bPxM=";
+    hash = "sha256-L0xeNgG58fxXt5eH+DJZ8olthCcAb2rKQhWdKhl8QN8=";
   };
 
   doCheck = false; # tries to download toml-test suite
