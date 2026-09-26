From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mlxbf-bootctl: fix version
Date: Sat, 26 Sep 2026 23:00:28 +0000
Message-ID: <567268.patch.0c5eab1d920c@nixpkgs.nixlore.dev>
In-Reply-To: <567268@nixpkgs.nixlore.dev>
References: <567268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567268/commits/0c5eab1d920c9f2a7f3e75302b975ef9d465f58f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlxbf-bootctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ml/mlxbf-bootctl/package.nix b/pkgs/by-name/ml/mlxbf-bootctl/package.nix
index cad1b8a116f2..c7e2321be2ea 100644
--- a/pkgs/by-name/ml/mlxbf-bootctl/package.nix
+++ b/pkgs/by-name/ml/mlxbf-bootctl/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "mlxbf-bootctl";
-  version = "unstable-2025-01-16";
+  version = "1.1-6-unstable-2025-01-16";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
