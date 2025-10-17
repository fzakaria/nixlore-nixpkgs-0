From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.precis-i18n: 1.1.1 -> 1.1.2
Date: Fri, 17 Oct 2025 14:37:30 +0000
Message-ID: <452946.patch.8637f67f812d@nixpkgs.nixlore.dev>
In-Reply-To: <452946@nixpkgs.nixlore.dev>
References: <452946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452946/commits/8637f67f812d3ec8ef65b7aa9fceca2f951e8345
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/precis-i18n/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/precis-i18n/default.nix b/pkgs/development/python-modules/precis-i18n/default.nix
index 0f86be974e55..0bb66cd9a95e 100644
--- a/pkgs/development/python-modules/precis-i18n/default.nix
+++ b/pkgs/development/python-modules/precis-i18n/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "precis-i18n";
-  version = "1.1.1";
+  version = "1.1.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "byllyfish";
     repo = "precis_i18n";
     tag = "v${version}";
-    hash = "sha256-rtg3u8lnnmQFPsNC52LNVoEVu6CeHzAWvOjWBlzLKC4=";
+    hash = "sha256-ZMj9KqiPVrpmq4/FweLMDxWQVQEtykimNhMTS9Mh5QY=";
   };
 
   pythonImportsCheck = [ "precis_i18n" ];
