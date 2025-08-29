From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-sqlite: 0.2.0-unstable-2025-01-21 -> 1.1.0
Date: Fri, 29 Aug 2025 07:49:36 +0000
Message-ID: <438158.patch.552a1a57c687@nixpkgs.nixlore.dev>
In-Reply-To: <438158@nixpkgs.nixlore.dev>
References: <438158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438158/commits/552a1a57c687945e4d60a12c1942edea93734295
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-sqlite/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index 917c2032b050..029ce9e5ce95 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pysigma-backend-sqlite";
-  version = "0.2.0-unstable-2025-01-21";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
