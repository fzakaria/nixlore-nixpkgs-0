From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] galario: pytest-cov -> pytest-cov-stub
Date: Tue, 10 Nov 2026 16:19:02 +0000
Message-ID: <586222.patch.decb76cdef50@nixpkgs.nixlore.dev>
In-Reply-To: <586222@nixpkgs.nixlore.dev>
References: <586222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586222/commits/decb76cdef50e0efc6fda0aa6e03265b6f76e6f0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galario/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/galario/package.nix b/pkgs/by-name/ga/galario/package.nix
index 6b6a54c61d6f..ba5c836803a8 100644
--- a/pkgs/by-name/ga/galario/package.nix
+++ b/pkgs/by-name/ga/galario/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = lib.optionals enablePython [
     pythonPackages.scipy
-    pythonPackages.pytest-cov
+    pythonPackages.pytest-cov-stub
   ];
 
   preConfigure = ''
