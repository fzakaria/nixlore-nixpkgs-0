From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dr14_tmeter: set __structuredAttrs, use SRI-hash
Date: Thu, 21 May 2026 22:36:47 +0000
Message-ID: <522820.patch.32e9c26f9242@nixpkgs.nixlore.dev>
In-Reply-To: <522820@nixpkgs.nixlore.dev>
References: <522820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522820/commits/32e9c26f9242c332718dc4a2bfd1d0a1f0df5f1b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/dr/dr14_tmeter/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
index 34f57c0b7deb..27696128cbec 100644
--- a/pkgs/by-name/dr/dr14_tmeter/package.nix
+++ b/pkgs/by-name/dr/dr14_tmeter/package.nix
@@ -13,12 +13,13 @@ python3Packages.buildPythonApplication {
   pname = "dr14_tmeter";
   version = "1.0.16-unstable-2025-09-27";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "hboetes";
     repo = "dr14_t.meter";
     rev = "f9d62f60c30d9404d4c4b644931e76049332310c";
-    sha256 = "sha256-3z9Gi32aG6Tk9UHpfT1VqmBZpFJrlKB+NZFu3CH+18U=";
+    hash = "sha256-3z9Gi32aG6Tk9UHpfT1VqmBZpFJrlKB+NZFu3CH+18U=";
   };
 
   build-system = with python3Packages; [ setuptools ];
