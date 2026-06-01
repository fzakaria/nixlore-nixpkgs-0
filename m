From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leet-helix: 0.2.3-unstable-2026-02-24 -> 0-unstable-2026-03-01
Date: Mon, 01 Jun 2026 12:43:45 +0000
Message-ID: <526714.patch.ded0a10728ab@nixpkgs.nixlore.dev>
In-Reply-To: <526714@nixpkgs.nixlore.dev>
References: <526714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526714/commits/ded0a10728abba5f639ee25035d504f8421ec152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leet-helix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
index fe4b233459d2..7caa410f0286 100644
--- a/pkgs/by-name/le/leet-helix/package.nix
+++ b/pkgs/by-name/le/leet-helix/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication {
   pname = "leet-helix";
-  version = "0.2.3-unstable-2026-02-24";
+  version = "0-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "Jarrlist";
     repo = "LeetHelix";
-    rev = "d6e07920242ce852453d3d3b47d9418fda8baa8a";
-    hash = "sha256-29RMI66tvSJxh1P2osRCJLvIXbwPy2lPPqtEsKQIWe4=";
+    rev = "abfb38e8cfb9086a58306f3032ba7f0c4b1588ea";
+    hash = "sha256-ec9LWK/Vtb5+UoN9QKvYW3+RDOw6Dp4UxkeCW1BVnUQ=";
   };
 
   pyproject = true;
