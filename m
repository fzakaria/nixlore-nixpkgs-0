From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbom-cve-check: 1.3.5 -> 1.4.0
Date: Thu, 12 Nov 2026 18:38:14 +0000
Message-ID: <587306.patch.45646dc6ad39@nixpkgs.nixlore.dev>
In-Reply-To: <587306@nixpkgs.nixlore.dev>
References: <587306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587306/commits/45646dc6ad3943126f976d5d375a2474d70c86f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom-cve-check/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbom-cve-check/package.nix b/pkgs/by-name/sb/sbom-cve-check/package.nix
index f5cc54d63a62..4417cb2ca057 100644
--- a/pkgs/by-name/sb/sbom-cve-check/package.nix
+++ b/pkgs/by-name/sb/sbom-cve-check/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sbom-cve-check";
-  version = "1.3.5";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "sbom-cve-check";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i/OyAh/bBaAzhHZ9CKiR4XM6NtwPKRoLdMX+7yoef2w=";
+    hash = "sha256-nWwnDdlRawSUNzJfaa20AqkmtH35qVs0iH1M8O+I7IE=";
   };
 
   build-system = with python3Packages; [ hatchling ];
