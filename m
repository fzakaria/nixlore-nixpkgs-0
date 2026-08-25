From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cambrinary: 0.1.3-unstable-2023-07-16 -> 0.1.3
Date: Tue, 25 Aug 2026 16:30:30 +0000
Message-ID: <556448.patch.9c19d95fa478@nixpkgs.nixlore.dev>
In-Reply-To: <556448@nixpkgs.nixlore.dev>
References: <556448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556448/commits/9c19d95fa478fe6cc4fc78455744f874382e4b15
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambrinary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cambrinary/package.nix b/pkgs/by-name/ca/cambrinary/package.nix
index d68180dd58f0..14d077947274 100644
--- a/pkgs/by-name/ca/cambrinary/package.nix
+++ b/pkgs/by-name/ca/cambrinary/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "cambrinary";
-  version = "0.1.3-unstable-2023-07-16";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
