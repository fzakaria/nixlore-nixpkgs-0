From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.misoc: 0.12-unstable-2025-10-03 -> 0.12
Date: Tue, 07 Oct 2025 09:08:58 +0000
Message-ID: <449425.patch.43b899b4f174@nixpkgs.nixlore.dev>
In-Reply-To: <449425@nixpkgs.nixlore.dev>
References: <449425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449425/commits/43b899b4f17468f8395a880d49334e5c99fb15fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index 74d73dc5c964..d7257df025b5 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage {
   pname = "misoc";
-  version = "0.12-unstable-2025-10-03";
+  version = "0.12";
   format = "setuptools";
 
   src = fetchFromGitHub {
