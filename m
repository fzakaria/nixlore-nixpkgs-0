From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsrip: 0.3.0 -> 0.3.1
Date: Thu, 03 Dec 2026 21:13:07 +0000
Message-ID: <597212.patch.384d842d1ca7@nixpkgs.nixlore.dev>
In-Reply-To: <597212@nixpkgs.nixlore.dev>
References: <597212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597212/commits/384d842d1ca71e618af404a5b26b2a3ff612e44b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsrip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
index a8b46abe698c..d4df67e9ef74 100644
--- a/pkgs/by-name/pg/pgsrip/package.nix
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pgsrip";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "pgsrip";
     tag = finalAttrs.version;
-    hash = "sha256-tv5Fd6B9Fni7LEXmnZ0D14pfbOOlkO286N9848Xq80I=";
+    hash = "sha256-gu+n1yzdZGT/LCXgSb1oioYaydG76iS40tiEJC15yIo=";
   };
 
   build-system = with python3Packages; [ hatchling ];
