From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdftoipe: 7.2.29.2 -> 7.3.1.2
Date: Sat, 10 Oct 2026 13:29:08 +0000
Message-ID: <572489.patch.2cd08fd2c65b@nixpkgs.nixlore.dev>
In-Reply-To: <572489@nixpkgs.nixlore.dev>
References: <572489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572489/commits/2cd08fd2c65b2635e7e3d27b6faa2244f949f142
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdftoipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdftoipe/package.nix b/pkgs/by-name/pd/pdftoipe/package.nix
index 761e2582077b..ccdd29935385 100644
--- a/pkgs/by-name/pd/pdftoipe/package.nix
+++ b/pkgs/by-name/pd/pdftoipe/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdftoipe";
-  version = "7.2.29.2";
+  version = "7.3.1.2";
 
   src = fetchFromGitHub {
     owner = "otfried";
     repo = "ipe-tools";
     rev = "v${version}";
-    hash = "sha256-BLZKOq7/3QSuwR0yjrDiiIh9N93qk8ihbEPIQ2h+Ffc=";
+    hash = "sha256-WfAB66gfObZ/5xjsuK/l+9D0Q4Cy4emTSJpv2UzkCsU=";
   };
 
   sourceRoot = "${src.name}/pdftoipe";
