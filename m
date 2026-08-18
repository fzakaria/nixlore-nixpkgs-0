From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exabgp: 5.0.1 -> 5.0.10
Date: Tue, 18 Aug 2026 14:03:56 +0000
Message-ID: <553932.patch.ebff797ff97b@nixpkgs.nixlore.dev>
In-Reply-To: <553932@nixpkgs.nixlore.dev>
References: <553932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553932/commits/ebff797ff97b9a6a81c51390b26ec29cbb44f53c
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exabgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exabgp/package.nix b/pkgs/by-name/ex/exabgp/package.nix
index e89e1bfea0e4..7f14408827e1 100644
--- a/pkgs/by-name/ex/exabgp/package.nix
+++ b/pkgs/by-name/ex/exabgp/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exabgp";
-  version = "5.0.1";
+  version = "5.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Exa-Networks";
     repo = "exabgp";
     tag = finalAttrs.version;
-    hash = "sha256-UFo92jS/QmwTUEAhxQnbtY9K905jiBrJujfqGIUCUOg=";
+    hash = "sha256-Eurl+90P3x/mFMRqbgBPWlHIOnEVx1SZyJPc/ewyink=";
   };
 
   postPatch = ''
