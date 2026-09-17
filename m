From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-cve-check: 1.3.3 -> 1.3.5
Date: Thu, 17 Sep 2026 22:59:07 +0000
Message-ID: <564367.patch.866226da8d8f@nixpkgs.nixlore.dev>
In-Reply-To: <564367@nixpkgs.nixlore.dev>
References: <564367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564367/commits/866226da8d8f3b8622845a082bc503a72a411428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom-cve-check/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbom-cve-check/package.nix b/pkgs/by-name/sb/sbom-cve-check/package.nix
index edc0c58c7a2a..6131461d55ae 100644
--- a/pkgs/by-name/sb/sbom-cve-check/package.nix
+++ b/pkgs/by-name/sb/sbom-cve-check/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sbom-cve-check";
-  version = "1.3.3";
+  version = "1.3.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "bootlin";
     repo = "sbom-cve-check";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xCMT9qA7jde5u8OlV0nbvq+FCoqvnQUfBinNKqErodY=";
+    hash = "sha256-i/OyAh/bBaAzhHZ9CKiR4XM6NtwPKRoLdMX+7yoef2w=";
   };
 
   build-system = with python3Packages; [ hatchling ];
