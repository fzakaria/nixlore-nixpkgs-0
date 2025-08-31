From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.potentials: 0.4.0 -> 0.4.1
Date: Sun, 31 Aug 2025 23:38:57 +0000
Message-ID: <439023.patch.32eca66fcd64@nixpkgs.nixlore.dev>
In-Reply-To: <439023@nixpkgs.nixlore.dev>
References: <439023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439023/commits/32eca66fcd647d24edfb7eb98f1f6a8d74b56ae7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/potentials/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/potentials/default.nix b/pkgs/development/python-modules/potentials/default.nix
index df99f4caaa9d..7eb053c7bd36 100644
--- a/pkgs/development/python-modules/potentials/default.nix
+++ b/pkgs/development/python-modules/potentials/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "potentials";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "potentials";
     tag = "v${version}";
-    hash = "sha256-VDA3dQ34kvrs3XMfC0j3T63KrXlmOa/hPvOni/UkgP4=";
+    hash = "sha256-R6LGRmi6xeNp81qylXBAVdL62/SN87TvuyRqueQD6DA=";
   };
 
   build-system = [ setuptools ];
