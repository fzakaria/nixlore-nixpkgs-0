From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uarmsolver: 0.3.0 -> 0.4.0
Date: Wed, 10 Dec 2025 08:56:20 +0000
Message-ID: <469531.patch.fb0b1f662e0a@nixpkgs.nixlore.dev>
In-Reply-To: <469531@nixpkgs.nixlore.dev>
References: <469531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469531/commits/fb0b1f662e0abed4afc60c2efef95ccea1c7c271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uarmsolver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ua/uarmsolver/package.nix b/pkgs/by-name/ua/uarmsolver/package.nix
index 389c751d7f1f..3068201976a2 100644
--- a/pkgs/by-name/ua/uarmsolver/package.nix
+++ b/pkgs/by-name/ua/uarmsolver/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "uarmsolver";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "uARMSolver";
     rev = version;
-    sha256 = "sha256-IMlh6Y5iVouMZatR1uxw0gUNZBdh2qm56s+GEjcr1+M=";
+    sha256 = "sha256-fJtGZ1Y1mL/JjuaDbLfXb+AjTESEGjoh3ZEmhBZKotA=";
   };
 
   nativeBuildInputs = [ cmake ];
