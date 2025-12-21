From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvchecker: 2.19 -> 2.20
Date: Sun, 21 Dec 2025 13:01:14 +0000
Message-ID: <472951.patch.fcae5d9d9de3@nixpkgs.nixlore.dev>
In-Reply-To: <472951@nixpkgs.nixlore.dev>
References: <472951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472951/commits/fcae5d9d9de3a21f29652d53ffad28986f283f04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvchecker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 47a014cf5517..72b85f9558f4 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.19";
+  version = "2.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "nvchecker";
     tag = "v${version}";
-    hash = "sha256-C8g8uhuWOl3zPCjTaGs21yJ8k3tmvZE8U9LzSXoDSxE=";
+    hash = "sha256-udwflm3C7C6Q7rSA0x0+8uf1F5quy2okf2IyZqKtA3E=";
   };
 
   __darwinAllowLocalNetworking = true;
