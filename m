From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holehe: 0-unstable-2024-09-10 -> 1.61-unstable-2024-09-10
Date: Sat, 14 Nov 2026 15:07:52 +0000
Message-ID: <588223.patch.85f9148ae095@nixpkgs.nixlore.dev>
In-Reply-To: <588223@nixpkgs.nixlore.dev>
References: <588223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588223/commits/85f9148ae095fd04ea451d13bdee070e131c1770
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holehe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/holehe/package.nix b/pkgs/by-name/ho/holehe/package.nix
index 135057acb190..ec5040ed6494 100644
--- a/pkgs/by-name/ho/holehe/package.nix
+++ b/pkgs/by-name/ho/holehe/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "holehe";
-  version = "0-unstable-2023-05-18";
+  version = "1.61-unstable-2024-09-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "megadose";
     repo = "holehe";
-    rev = "bec2f582c286a4e32de4dfc1f241297f60bd8713";
-    hash = "sha256-dLfuQew6cqb32r9AMubuo51A7TeaIafEdZs0OrQF7Gg=";
+    rev = "14da70f588538936b20d238783c5e28a0772a2b3";
+    hash = "sha256-d3j2J5FMNwnL4ux05WQKLBtTFg7QM5zAmVbiFackP2M=";
   };
 
   postPatch = ''
