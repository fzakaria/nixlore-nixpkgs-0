From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-toml: 2.3.1 -> 2.4.3
Date: Wed, 17 Jun 2026 09:22:47 +0000
Message-ID: <532593.patch.aac4e73dc0b4@nixpkgs.nixlore.dev>
In-Reply-To: <532593@nixpkgs.nixlore.dev>
References: <532593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532593/commits/aac4e73dc0b47cfafeb8935b1b51e2c6df722f44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-toml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-toml/package.nix b/pkgs/by-name/go/go-toml/package.nix
index b07fcb035ae9..1f57c707b2c0 100644
--- a/pkgs/by-name/go/go-toml/package.nix
+++ b/pkgs/by-name/go/go-toml/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "2.3.1";
+  version = "2.4.3";
 in
 buildGoModule {
   pname = "go-toml";
@@ -14,7 +14,7 @@ buildGoModule {
     owner = "pelletier";
     repo = "go-toml";
     rev = "v${version}";
-    sha256 = "sha256-12PFm89E8GI2toBpEZWp+VaAlywI6yBoPjz421GhMu4=";
+    sha256 = "sha256-VkiNQVTUH/YnOIVPge4KVLiw/lZ4/8guS7afontAbE4=";
   };
 
   vendorHash = null;
