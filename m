From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arjun: 2.2.7-unstable-2025-02-20 -> 2.2.7
Date: Mon, 24 Aug 2026 10:27:02 +0000
Message-ID: <556034.patch.809fc327078a@nixpkgs.nixlore.dev>
In-Reply-To: <556034@nixpkgs.nixlore.dev>
References: <556034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556034/commits/809fc327078ac6537eb37283d92ba5d60ff40c72
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arjun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
index 04e3d2b784cb..abaf904953cc 100644
--- a/pkgs/by-name/ar/arjun/package.nix
+++ b/pkgs/by-name/ar/arjun/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "arjun";
-  version = "2.2.7-unstable-2025-02-20";
+  version = "2.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
