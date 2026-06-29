From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphlan: 0-unstable-2024-08-07 -> 1.1.3-unstable-2024-08-07
Date: Mon, 29 Jun 2026 20:24:05 +0000
Message-ID: <536789.patch.ea56382946e2@nixpkgs.nixlore.dev>
In-Reply-To: <536789@nixpkgs.nixlore.dev>
References: <536789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536789/commits/ea56382946e21ee7bfc51cfc20560018913a894b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphlan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphlan/package.nix b/pkgs/by-name/gr/graphlan/package.nix
index 1a09c13a91ce..3d4dcd726ef2 100644
--- a/pkgs/by-name/gr/graphlan/package.nix
+++ b/pkgs/by-name/gr/graphlan/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "graphlan";
-  version = "0-unstable-2024-08-07";
+  version = "1.1.3-unstable-2024-08-07";
   pyproject = true;
 
   src = fetchFromGitHub {
