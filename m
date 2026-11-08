From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomacs: 3.23.3 -> 3.23.4
Date: Sun, 08 Nov 2026 02:03:12 +0000
Message-ID: <584794.patch.7ddfae001da7@nixpkgs.nixlore.dev>
In-Reply-To: <584794@nixpkgs.nixlore.dev>
References: <584794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584794/commits/7ddfae001da7b8ad21e9e4dcdb68bd4bc837930a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomacs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
index 2eeee223b11d..e574f6560000 100644
--- a/pkgs/by-name/no/nomacs/package.nix
+++ b/pkgs/by-name/no/nomacs/package.nix
@@ -14,8 +14,8 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nomacs";
-  version = "3.23.3";
-  hash = "sha256-Liv09fgwQs6c0mA/35I+fAQV32SrG4gnFTewftfn/h8=";
+  version = "3.23.4";
+  hash = "sha256-G0Nxb5bXz+ZEe9pSKb2KKg9k4tQQ/4ZoXReef3buiSE=";
 
   src = fetchFromGitHub {
     owner = "nomacs";
