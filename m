From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.mypy-boto3-network-firewall: 1.41.0 -> 1.41.4
Date: Wed, 26 Nov 2025 13:28:26 +0000
Message-ID: <465259.patch.4f5c083ccd98@nixpkgs.nixlore.dev>
In-Reply-To: <465259@nixpkgs.nixlore.dev>
References: <465259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465259/commits/4f5c083ccd9828cff63f1e333a24e2cefd543208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c349c687c3c8..44be50d32412 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -949,8 +949,8 @@ in
       "sha256-C/z9M2aQFWjZVY34bz6D7PbUpkKv3qd7DqByt48FRnk=";
 
   mypy-boto3-network-firewall =
-    buildMypyBoto3Package "network-firewall" "1.41.0"
-      "sha256-0rtTR067/fJ9ZocM6QNDqA5x0CEqjO4uKA8WMB/wOtE=";
+    buildMypyBoto3Package "network-firewall" "1.41.4"
+      "sha256-iv7MyS9Y2XOR+IpiGvx2mRv2VCaOotymzqCp7mNTJeo=";
 
   mypy-boto3-networkmanager =
     buildMypyBoto3Package "networkmanager" "1.41.1"
