From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantities: 0.16.4 -> 0.17.0
Date: Wed, 25 Nov 2026 20:56:05 +0000
Message-ID: <593277.patch.f05cb571888c@nixpkgs.nixlore.dev>
In-Reply-To: <593277@nixpkgs.nixlore.dev>
References: <593277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593277/commits/f05cb571888c7405b9ad83bccfd25898a51d6160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantities/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quantities/default.nix b/pkgs/development/python-modules/quantities/default.nix
index 353e3c0972f0..f4a1829c72b4 100644
--- a/pkgs/development/python-modules/quantities/default.nix
+++ b/pkgs/development/python-modules/quantities/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "quantities";
-  version = "0.16.4";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-quantities";
     repo = "python-quantities";
     tag = "v${version}";
-    hash = "sha256-a+UtNvcnQr4z87tpidx99u46M2H+EKtQ1EzIG5zQnmI=";
+    hash = "sha256-BymcrPQROrgRXxxX1po+t/eIJ7WujK+MijcMYKhNo08=";
   };
 
   build-system = [
